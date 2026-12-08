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
;;;; package org.allbinary.logic.system.hardware.components.linux

(defclass Media (JObject)
  ((f_data :initform nil)))

(JR.registerInterfaces (quote Media) (quote (HardwareComponentInterface MediaInterface )))

    
(defun Media.jnew_1 (l_data)
  (let ((this (make-instance 'Media)))
    (Media.jinit_1 this l_data)
    this))

(defun Media.jinit_1 (this l_data)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_data) l_data)))
  this)

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this Media) l_componentInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Media))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_data)))))
(JR.inheritStatics "Media" "HardwareComponentInterface")
(JR.inheritStatics "Media" "MediaInterface")


(JR.classPackage "Media" "org.allbinary.logic.system.hardware.components.linux")

