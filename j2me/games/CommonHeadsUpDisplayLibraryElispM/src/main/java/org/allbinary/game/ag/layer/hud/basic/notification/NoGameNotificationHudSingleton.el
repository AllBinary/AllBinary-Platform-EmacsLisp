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
;;;; package org.allbinary.game.ag.layer.hud.basic.notification

(defclass NoGameNotificationHudSingleton (JObject)
  ((f_logUtil :initform nil)
   (f_gameNotificationHud :initform nil)))

(defvar NoGameNotificationHudSingleton.jcell_instance :jnone)
(defun NoGameNotificationHudSingleton.jstatic_instance ()
  (when (eq NoGameNotificationHudSingleton.jcell_instance :jnone) (setq NoGameNotificationHudSingleton.jcell_instance nil) (setq NoGameNotificationHudSingleton.jcell_instance (NoGameNotificationHudSingleton.jnew_0)))
  NoGameNotificationHudSingleton.jcell_instance)
(defun NoGameNotificationHudSingleton.jset_instance (value) (setq NoGameNotificationHudSingleton.jcell_instance value))
(gv-define-simple-setter NoGameNotificationHudSingleton.jstatic_instance NoGameNotificationHudSingleton.jset_instance)

    
(defun NoGameNotificationHudSingleton.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NoGameNotificationHudSingleton.jstatic_instance)))))

    
(defun NoGameNotificationHudSingleton.jnew_0 ()
  (let ((this (make-instance 'NoGameNotificationHudSingleton)))
    (NoGameNotificationHudSingleton.jinit_0 this)
    this))

(defun NoGameNotificationHudSingleton.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_gameNotificationHud) (GameNotificationHud.jstatic_NULL_GAME_NOTIFICATION))
  (let (l_basicHudFactory l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_basicHudFactory (BasicHudFactory.jm_getInstance_0))
            (setf (JR.lexicalField this 'f_gameNotificationHud) (NoGameGameNotificationHud.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getGameNotificationHud_0) (cl-defgeneric jm_getGameNotificationHud_0 (this)))
(cl-defmethod jm_getGameNotificationHud_0 ((this NoGameNotificationHudSingleton))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_gameNotificationHud)))))


(JR.classPackage "NoGameNotificationHudSingleton" "org.allbinary.game.ag.layer.hud.basic.notification")

