;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.logic.communication.log.config.type

(defclass LogConfigTypeFactory (JObject)
  ((f_NO_DESCRIPTION :initform nil)
   (f_INIT_SERVER :initform nil)
   (f_LOBBY_SERVER :initform nil)
   (f_GAME_SERVER :initform nil)
   (f_GAME_SIMULATOR :initform nil)
   (f_CUSTOM_TYPES :initform nil)))

(defvar LogConfigTypeFactory.jcell_instance :jnone)
(defun LogConfigTypeFactory.jstatic_instance ()
  (when (eq LogConfigTypeFactory.jcell_instance :jnone) (setq LogConfigTypeFactory.jcell_instance nil) (setq LogConfigTypeFactory.jcell_instance (LogConfigTypeFactory.jnew_0)))
  LogConfigTypeFactory.jcell_instance)
(defun LogConfigTypeFactory.jset_instance (value) (setq LogConfigTypeFactory.jcell_instance value))
(gv-define-simple-setter LogConfigTypeFactory.jstatic_instance LogConfigTypeFactory.jset_instance)

    
(defun LogConfigTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LogConfigTypeFactory.jstatic_instance)))))

    
(defun LogConfigTypeFactory.jnew_0 ()
  (let ((this (make-instance 'LogConfigTypeFactory)))
    (LogConfigTypeFactory.jinit_0 this)
    this))

(defun LogConfigTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_NO_DESCRIPTION) "No Description")
    (setf (slot-value this 'f_INIT_SERVER) (LogConfigType.jnew_2 "Init Server" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_LOBBY_SERVER) (LogConfigType.jnew_2 "Lobby Server" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_GAME_SERVER) (LogConfigType.jnew_2 "Game Server" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_GAME_SIMULATOR) (LogConfigType.jnew_2 "Game Simulator" (JR.lexicalField this 'f_NO_DESCRIPTION)))
    (setf (slot-value this 'f_CUSTOM_TYPES) (LogConfigType.jnew_2 "Custom Types" (JR.lexicalField this 'f_NO_DESCRIPTION)))
  (let ()
    (cl-block jreturn
        (jm_add_1 (LogConfigTypes.jstatic_LOGGING) (JR.lexicalField this 'f_INIT_SERVER))))
  this)


(JR.classPackage "LogConfigTypeFactory" "org.allbinary.logic.communication.log.config.type")

