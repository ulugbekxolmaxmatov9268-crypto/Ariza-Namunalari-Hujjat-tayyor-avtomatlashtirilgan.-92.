FROM nginx:alpine

COPY index.html styles.css script.js /usr/share/nginx/html/

EXPOSE 80
function showTime() {
	document.getElementById('currentTime').innerHTML = new Date().toUTCString();
}
showTime();
setInterval(function () {
	showTime();
}, body{
  padding: 25px;
}
.title {
	color: #5C6AC4;
}1000);
