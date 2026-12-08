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
;;;; package org.allbinary.input.automation.module.actions.script.condition.processors.output

(defclass ImageActionScriptOutputInterface (JObject)
  ())

(JR.registerInterfaces (quote ImageActionScriptOutputInterface) (quote (ProfileActionScriptOutputInterface )))

(defun ImageActionScriptOutputInterface.jnew_0 ()
  (let ((this (make-instance 'ImageActionScriptOutputInterface)))
    (ImageActionScriptOutputInterface.jinit_0 this)
    this))

(defun ImageActionScriptOutputInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getImageTypes_0) (cl-defgeneric jm_getImageTypes_0 (this)))
(cl-defmethod jm_getImageTypes_0 ((this ImageActionScriptOutputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getImageTypes")))

    
(unless (fboundp 'jm_setImageTypes_1) (cl-defgeneric jm_setImageTypes_1 (this p1)))
(cl-defmethod jm_setImageTypes_1 ((this ImageActionScriptOutputInterface) l_imageTypes)
  (JR.throw (JR.newException "AbstractMethodError" "setImageTypes")))

    
(unless (fboundp 'jm_isSaved_0) (cl-defgeneric jm_isSaved_0 (this)))
(cl-defmethod jm_isSaved_0 ((this ImageActionScriptOutputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isSaved")))

    
(unless (fboundp 'jm_setSaved_1) (cl-defgeneric jm_setSaved_1 (this p1)))
(cl-defmethod jm_setSaved_1 ((this ImageActionScriptOutputInterface) l_saved)
  (JR.throw (JR.newException "AbstractMethodError" "setSaved")))

    
(unless (fboundp 'jm_isDisplay_0) (cl-defgeneric jm_isDisplay_0 (this)))
(cl-defmethod jm_isDisplay_0 ((this ImageActionScriptOutputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "isDisplay")))

    
(unless (fboundp 'jm_setDisplay_1) (cl-defgeneric jm_setDisplay_1 (this p1)))
(cl-defmethod jm_setDisplay_1 ((this ImageActionScriptOutputInterface) l_display)
  (JR.throw (JR.newException "AbstractMethodError" "setDisplay")))

    
(unless (fboundp 'jm_log_0) (cl-defgeneric jm_log_0 (this)))
(cl-defmethod jm_log_0 ((this ImageActionScriptOutputInterface))
  (JR.throw (JR.newException "AbstractMethodError" "log")))
(JR.inheritStatics "ImageActionScriptOutputInterface" "ProfileActionScriptOutputInterface")


(JR.classPackage "ImageActionScriptOutputInterface" "org.allbinary.input.automation.module.actions.script.condition.processors.output")

