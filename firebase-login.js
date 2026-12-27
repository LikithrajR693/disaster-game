(function () {
  var config = {apiKey: 'AIzaSyDkSnD8raYVISlSFuHBRrJzHRFrvyalf_k', authDomain: 'disaster-game.firebaseapp.com', projectId: 'disaster-game', storageBucket: 'disaster-game.firebasestorage.app', messagingSenderId: '350352348885', appId: '1:350352348885:web:a9d4d6ff9e15738004345c'};
  var pending = [];
  var ready = false;
  window.firebaseAuthBridge = {
    signIn: function (callback) { if (!ready) pending.push(callback); else signIn(callback); },
    deleteAccount: function (callback) {
      if (!ready || !firebase.auth().currentUser) { callback(JSON.stringify({ok: false, error: 'No signed-in account'})); return; }
      firebase.auth().currentUser.delete().then(function () { callback(JSON.stringify({ok: true})); })
        .catch(function (error) { callback(JSON.stringify({ok: false, error: error.code || error.message || 'Account deletion failed'})); });
    }
  };
  function signIn(callback) {
    firebase.auth().signInWithPopup(new firebase.auth.GoogleAuthProvider()).then(function (result) {
      var user = result.user;
      callback(JSON.stringify({ok: true, uid: user.uid, name: user.displayName || 'Responder', email: user.email || ''}));
    }).catch(function (error) { callback(JSON.stringify({ok: false, error: error.code || error.message || 'Sign-in failed'})); });
  }
  function load(src, done) {
    var script = document.createElement('script'); script.src = src; script.crossOrigin = 'anonymous'; script.onload = done;
    script.onerror = function () { pending.splice(0).forEach(function (callback) { callback(JSON.stringify({ok: false, error: 'Firebase SDK failed to load'})); }); };
    document.head.appendChild(script);
  }
  load('https://www.gstatic.com/firebasejs/10.14.1/firebase-app-compat.js', function () {
    load('https://www.gstatic.com/firebasejs/10.14.1/firebase-auth-compat.js', function () {
      if (!firebase.apps.length) firebase.initializeApp(config);
      ready = true; pending.splice(0).forEach(signIn);
    });
  });
}());
