var express = require('express');
var path = require('path');
var nunjucks = require('nunjucks');
var bodyParser = require('body-parser');

var app = express();

app.db = require('./db');

nunjucks.configure('views', {
  autoescape: true,
  express: app
});
app.set('view engine', 'html');
app.use(bodyParser.json());
app.use(bodyParser.urlencoded({ extended: false }));
app.use(require('node-compass')({mode: 'compress'}));
app.use(express.static(path.join(__dirname, '..', 'public')));

app = require('./routes')(app);

exports = module.exports = require('./sockets')(app);