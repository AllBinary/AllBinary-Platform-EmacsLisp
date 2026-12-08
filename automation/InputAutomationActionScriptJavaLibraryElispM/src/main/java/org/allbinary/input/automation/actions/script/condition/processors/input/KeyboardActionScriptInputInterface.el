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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass KeyboardActionScriptInputInterface (JObject)
  ())

(JR.registerInterfaces (quote KeyboardActionScriptInputInterface) (quote (ProfileActionScriptInputInterface )))

(defun KeyboardActionScriptInputInterface.jnew_0 ()
  (let ((this (make-instance 'KeyboardActionScriptInputInterface)))
    (KeyboardActionScriptInputInterface.jinit_0 this)
    this))

(defun KeyboardActionScriptInputInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getDelayBetweenKeys_0) (cl-defgeneric jm_getDelayBetweenKeys_0 (this)))
(cl-defmethod jm_getDelayBetweenKeys_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getDelayBetweenKeys")))

    
(unless (fboundp 'jm_getKeyArray_0) (cl-defgeneric jm_getKeyArray_0 (this)))
(cl-defmethod jm_getKeyArray_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getKeyArray")))

    
(unless (fboundp 'jm_isPress_0) (cl-defgeneric jm_isPress_0 (this)))
(cl-defmethod jm_isPress_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isPress")))

    
(unless (fboundp 'jm_isRelease_0) (cl-defgeneric jm_isRelease_0 (this)))
(cl-defmethod jm_isRelease_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isRelease")))

    
(unless (fboundp 'jm_isNormal_0) (cl-defgeneric jm_isNormal_0 (this)))
(cl-defmethod jm_isNormal_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isNormal")))

    
(unless (fboundp 'jm_setPress_1) (cl-defgeneric jm_setPress_1 (this p1)))
(cl-defmethod jm_setPress_1 ((this KeyboardActionScriptInputInterface) l_press)
  (JR.throw (JR.newException "AbstractMethodError" "setPress")))

    
(unless (fboundp 'jm_setRelease_1) (cl-defgeneric jm_setRelease_1 (this p1)))
(cl-defmethod jm_setRelease_1 ((this KeyboardActionScriptInputInterface) l_release)
  (JR.throw (JR.newException "AbstractMethodError" "setRelease")))

    
(unless (fboundp 'jm_setNormal_0) (cl-defgeneric jm_setNormal_0 (this)))
(cl-defmethod jm_setNormal_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "setNormal")))

    
(unless (fboundp 'jm_getText_0) (cl-defgeneric jm_getText_0 (this)))
(cl-defmethod jm_getText_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getText")))

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this KeyboardActionScriptInputInterface) l_text)
  (JR.throw (JR.newException "AbstractMethodError" "setText")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this KeyboardActionScriptInputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))
(JR.inheritStatics "KeyboardActionScriptInputInterface" "ProfileActionScriptInputInterface")


(JR.classPackage "KeyboardActionScriptInputInterface" "org.allbinary.input.automation.actions.script.condition.processors.input")

