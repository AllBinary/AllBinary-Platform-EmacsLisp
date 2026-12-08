;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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
;;;; package org.allbinary.graphics.font

(defclass UpdateMyFontProcessor (MyFontProcessor)
  ((f_updateMeasurementProcessor :initform nil)))

    
(defun UpdateMyFontProcessor.jnew_1 (l_keyValueDrawCharArray)
  (let ((this (make-instance 'UpdateMyFontProcessor)))
    (UpdateMyFontProcessor.jinit_1 this l_keyValueDrawCharArray)
    this))

(defun UpdateMyFontProcessor.jinit_1 (this l_keyValueDrawCharArray)
  (JR.superInit "MyFontProcessor" 0 this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_updateMeasurementProcessor) l_keyValueDrawCharArray)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this UpdateMyFontProcessor) l_graphics)
  (if (or (and l_graphics (with-no-warnings (cl-next-method-p)) (cl-find-class 'Graphics) (not (JR.instanceOf l_graphics 'Graphics)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (jm_updateMeasurement_1 (JR.lexicalField this 'f_updateMeasurementProcessor) l_graphics)))))
(JR.inheritStatics "UpdateMyFontProcessor" "MyFontProcessor")


(JR.classPackage "UpdateMyFontProcessor" "org.allbinary.graphics.font")

