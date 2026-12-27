(function () {
  var c = document.createElement('script');
  c.src = 'https://www.gstatic.com/firebasejs/10.12.2/firebase-app-compat.js';
  c.crossOrigin = 'anonymous';
  c.onload = function () {
    var a = document.createElement('script');
    a.src = 'https://www.gstatic.com/firebasejs/10.12.2/firebase-auth-compat.js';
    a.crossOrigin = 'anonymous';
    a.onload = function () {
      firebase.initializeApp({apiKey:'AIzaSyDkSnD8raYVISlSFuHBRrJzHRFrvyalf_k',authDomain:'disaster-game.firebaseapp.com',projectId:'disaster-game',storageBucket:'disaster-game.firebasestorage.app',messagingSenderId:'350352348885',appId:'1:350352348885:web:a9d4d6ff9e15738004345c'});
      var b=document.createElement('button'); b.textContent='SIGN IN WITH GOOGLE'; b.style='position:fixed;top:20px;right:20px;z-index:9999;padding:12px 18px;background:#4285f4;color:white;border:0;border-radius:6px;font-weight:bold;cursor:pointer'; document.body.appendChild(b);
      b.onclick=function(){firebase.auth().signInWithPopup(new firebase.auth.GoogleAuthProvider()).then(function(r){b.textContent='SIGNED IN: '+(r.user.displayName||r.user.email);}).catch(function(e){b.textContent='SIGN-IN ERROR'; console.error(e);});};
    }; document.head.appendChild(a);
  }; document.head.appendChild(c);
}());
