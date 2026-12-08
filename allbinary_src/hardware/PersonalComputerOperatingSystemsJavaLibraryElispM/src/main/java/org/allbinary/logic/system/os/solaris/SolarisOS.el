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
;;;; package org.allbinary.logic.system.os.solaris

(defclass SolarisOS (GenericOperatingSystem)
  ())

    
(defun SolarisOS.jnew_0 ()
  (let ((this (make-instance 'SolarisOS)))
    (SolarisOS.jinit_0 this)
    this))

(defun SolarisOS.jinit_0 (this)
  (JR.superInit "GenericOperatingSystem" 0 this)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_scalable) t)))
  this)

    
(unless (fboundp 'jm_isAutoHide_0) (cl-defgeneric jm_isAutoHide_0 (this)))
(cl-defmethod jm_isAutoHide_0 ((this SolarisOS))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))
(JR.inheritStatics "SolarisOS" "GenericOperatingSystem")


(JR.classPackage "SolarisOS" "org.allbinary.logic.system.os.solaris")

