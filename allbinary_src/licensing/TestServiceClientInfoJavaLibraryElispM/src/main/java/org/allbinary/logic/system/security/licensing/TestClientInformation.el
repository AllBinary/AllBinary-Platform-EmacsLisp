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

(defclass TestClientInformation (AbeClientInformation)
  ())

    
(defun TestClientInformation.jnew_0 ()
  (let ((this (make-instance 'TestClientInformation)))
    (TestClientInformation.jinit_0 this)
    this))

(defun TestClientInformation.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbeClientInformation" 4 this "Test App Name" "0.0.1" "Test App Name 0.0.1" "TA") nil)))
  this)
(JR.inheritStatics "TestClientInformation" "AbeClientInformation")


(JR.classPackage "TestClientInformation" "org.allbinary.logic.system.security.licensing")

