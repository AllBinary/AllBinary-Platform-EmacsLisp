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
;;;; package org.allbinary.logic.system.security.licensing

(defclass LockedFeatureNotificationUtil (JObject)
  ((f_gameNotificationEvent :initform nil)))

(defvar LockedFeatureNotificationUtil.jcell_instance :jnone)
(defun LockedFeatureNotificationUtil.jstatic_instance ()
  (when (eq LockedFeatureNotificationUtil.jcell_instance :jnone) (setq LockedFeatureNotificationUtil.jcell_instance nil) (setq LockedFeatureNotificationUtil.jcell_instance (LockedFeatureNotificationUtil.jnew_0)))
  LockedFeatureNotificationUtil.jcell_instance)
(defun LockedFeatureNotificationUtil.jset_instance (value) (setq LockedFeatureNotificationUtil.jcell_instance value))
(gv-define-simple-setter LockedFeatureNotificationUtil.jstatic_instance LockedFeatureNotificationUtil.jset_instance)

(defun LockedFeatureNotificationUtil.jnew_0 ()
  (let ((this (make-instance 'LockedFeatureNotificationUtil)))
    (LockedFeatureNotificationUtil.jinit_0 this)
    this))

(defun LockedFeatureNotificationUtil.jinit_0 (this)
    (setf (slot-value this 'f_gameNotificationEvent) (GameNotificationEvent.jnew_5 this (slot-value (LicenseStrings.jm_getInstance_0) 'f_LOCKED) (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) 3) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_RED) (slot-value (BooleanFactory.jm_getInstance_0) 'f_FALSE)))
  this)

    
(defun LockedFeatureNotificationUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LockedFeatureNotificationUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_fire_0) (cl-defgeneric jm_fire_0 (this)))
(cl-defmethod jm_fire_0 ((this LockedFeatureNotificationUtil))
  (let ()
    (cl-block jreturn
        (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (ErrorSound.jm_getInstance_0))
        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_gameNotificationEvent)))))

    
(unless (fboundp 'jm_fireWithColor_1) (cl-defgeneric jm_fireWithColor_1 (this p1)))
(cl-defmethod jm_fireWithColor_1 ((this LockedFeatureNotificationUtil) l_basicColor)
  (let ()
    (cl-block jreturn
        (jm_add_1 (PrimaryPlayerQueueFactory.jm_getInstance_0) (ErrorSound.jm_getInstance_0))
        (jm_setBasicColorP_1 (JR.lexicalField this 'f_gameNotificationEvent) l_basicColor)
        (jm_fireEvent_1 (GameNotificationEventHandler.jm_getInstance_0) (JR.lexicalField this 'f_gameNotificationEvent)))))


(JR.classPackage "LockedFeatureNotificationUtil" "org.allbinary.logic.system.security.licensing")

