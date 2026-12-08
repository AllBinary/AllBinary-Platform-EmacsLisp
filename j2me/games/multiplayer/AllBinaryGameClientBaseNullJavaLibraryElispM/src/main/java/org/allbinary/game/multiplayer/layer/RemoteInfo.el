;;; -*- lexical-binding: t; -*-
;;;; 
;;;; To change this license header, choose License Headers in Project Properties. 
;;;; To change this template file, choose Tools | Templates 
;;;; and open the template in the editor.  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.game.multiplayer.layer

(defclass RemoteInfo (JObject)
  ())

(defvar RemoteInfo.jcell_NEW_PLAYER_ID :jnone)
(defun RemoteInfo.jstatic_NEW_PLAYER_ID ()
  (when (eq RemoteInfo.jcell_NEW_PLAYER_ID :jnone) (setq RemoteInfo.jcell_NEW_PLAYER_ID 0) (setq RemoteInfo.jcell_NEW_PLAYER_ID 0))
  RemoteInfo.jcell_NEW_PLAYER_ID)
(defun RemoteInfo.jset_NEW_PLAYER_ID (value) (setq RemoteInfo.jcell_NEW_PLAYER_ID value))
(gv-define-simple-setter RemoteInfo.jstatic_NEW_PLAYER_ID RemoteInfo.jset_NEW_PLAYER_ID)

(defvar RemoteInfo.jcell_REMOTE_INFO :jnone)
(defun RemoteInfo.jstatic_REMOTE_INFO ()
  (when (eq RemoteInfo.jcell_REMOTE_INFO :jnone) (setq RemoteInfo.jcell_REMOTE_INFO nil) (setq RemoteInfo.jcell_REMOTE_INFO (RemoteInfo.jnew_4 (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (JR.i32 (- 1)) (JR.i32 (- 1)) (RemoteInfo.jstatic_NEW_PLAYER_ID))))
  RemoteInfo.jcell_REMOTE_INFO)
(defun RemoteInfo.jset_REMOTE_INFO (value) (setq RemoteInfo.jcell_REMOTE_INFO value))
(gv-define-simple-setter RemoteInfo.jstatic_REMOTE_INFO RemoteInfo.jset_REMOTE_INFO)

    
(defun RemoteInfo.jnew_4 (l_username l_actorSessionId l_playerInputId l_id)
  (let ((this (make-instance 'RemoteInfo)))
    (RemoteInfo.jinit_4 this l_username l_actorSessionId l_playerInputId l_id)
    this))

(defun RemoteInfo.jinit_4 (this l_username l_actorSessionId l_playerInputId l_id)
  (let ()
    (cl-block jreturn nil))
  this)


(JR.classPackage "RemoteInfo" "org.allbinary.game.multiplayer.layer")

