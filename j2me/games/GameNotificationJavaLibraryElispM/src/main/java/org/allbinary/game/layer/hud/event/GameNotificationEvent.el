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
;;;; package org.allbinary.game.layer.hud.event

(defclass GameNotificationEvent (AllBinaryEventObject)
  ((f_string :initform nil)
   (f_seconds :initform nil)
   (f_basicColor :initform nil)
   (f_removeable :initform nil)))

    
(defun GameNotificationEvent.jnew_5 (l_anyType l_string l_seconds l_basicColor l_permanent)
  (let ((this (make-instance 'GameNotificationEvent)))
    (GameNotificationEvent.jinit_5 this l_anyType l_string l_seconds l_basicColor l_permanent)
    this))

(defun GameNotificationEvent.jinit_5 (this l_anyType l_string l_seconds l_basicColor l_permanent)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AllBinaryEventObject" 1 this l_anyType)
    (setf (slot-value this 'f_string) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
    
    (setf (slot-value this 'f_basicColor) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK))
     nil)
        (jm_setString_1 this l_string)
        (setf (JR.lexicalField this 'f_seconds) l_seconds)
        (jm_setBasicColorP_1 this l_basicColor)
        (setf (JR.lexicalField this 'f_removeable) l_permanent)))
  this)

    
(unless (fboundp 'jm_getString_0) (cl-defgeneric jm_getString_0 (this)))
(cl-defmethod jm_getString_0 ((this GameNotificationEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_string)))))

    
(unless (fboundp 'jm_getSeconds_0) (cl-defgeneric jm_getSeconds_0 (this)))
(cl-defmethod jm_getSeconds_0 ((this GameNotificationEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_seconds)))))

    
(unless (fboundp 'jm_getBasicColorP_0) (cl-defgeneric jm_getBasicColorP_0 (this)))
(cl-defmethod jm_getBasicColorP_0 ((this GameNotificationEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_basicColor)))))

    
(unless (fboundp 'jm_getPermanent_0) (cl-defgeneric jm_getPermanent_0 (this)))
(cl-defmethod jm_getPermanent_0 ((this GameNotificationEvent))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_removeable)))))

    
(unless (fboundp 'jm_setString_1) (cl-defgeneric jm_setString_1 (this p1)))
(cl-defmethod jm_setString_1 ((this GameNotificationEvent) l_string)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_string) l_string))))

    
(unless (fboundp 'jm_setBasicColorP_1) (cl-defgeneric jm_setBasicColorP_1 (this p1)))
(cl-defmethod jm_setBasicColorP_1 ((this GameNotificationEvent) l_basicColor)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_basicColor) l_basicColor))))
(JR.inheritStatics "GameNotificationEvent" "AllBinaryEventObject")


(JR.classPackage "GameNotificationEvent" "org.allbinary.game.layer.hud.event")

