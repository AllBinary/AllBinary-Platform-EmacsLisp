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

(defclass StoreAppClientInformation (AbeClientInformation)
  ((f_longArrayIdentifier :initform nil)))

(JR.registerInterfaces (quote StoreAppClientInformation) (quote (LongArrayIdentifierInterface )))

    
(defun StoreAppClientInformation.jnew_5 (l_name l_version l_specialName l_shortName l_longArrayIdentifier)
  (let ((this (make-instance 'StoreAppClientInformation)))
    (StoreAppClientInformation.jinit_5 this l_name l_version l_specialName l_shortName l_longArrayIdentifier)
    this))

(defun StoreAppClientInformation.jinit_5 (this l_name l_version l_specialName l_shortName l_longArrayIdentifier)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "AbeClientInformation" 4 this l_name l_version l_specialName l_shortName)
     nil)
        (setf (JR.lexicalField this 'f_longArrayIdentifier) l_longArrayIdentifier)))
  this)

    
(unless (fboundp 'jm_getLongArrayIdentifier_0) (cl-defgeneric jm_getLongArrayIdentifier_0 (this)))
(cl-defmethod jm_getLongArrayIdentifier_0 ((this StoreAppClientInformation))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_longArrayIdentifier)))))
(JR.inheritStatics "StoreAppClientInformation" "AbeClientInformation")
(JR.inheritStatics "StoreAppClientInformation" "LongArrayIdentifierInterface")


(JR.classPackage "StoreAppClientInformation" "org.allbinary.logic.system.security.licensing")

