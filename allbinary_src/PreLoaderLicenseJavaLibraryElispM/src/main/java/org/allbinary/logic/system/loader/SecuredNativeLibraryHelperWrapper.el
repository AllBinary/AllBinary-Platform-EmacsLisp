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
;;;; package org.allbinary.logic.system.loader

(defclass SecuredNativeLibraryHelperWrapper (NativeLibraryHelperWrapper)
  ((f_securedNativeLibraryInterface :initform nil)))

    
(defun SecuredNativeLibraryHelperWrapper.jnew_1 (l_securedNativeLibraryInterface)
  (let ((this (make-instance 'SecuredNativeLibraryHelperWrapper)))
    (SecuredNativeLibraryHelperWrapper.jinit_1 this l_securedNativeLibraryInterface)
    this))

(defun SecuredNativeLibraryHelperWrapper.jinit_1 (this l_securedNativeLibraryInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "NativeLibraryHelperWrapper" 1 this (jm_getLibraryName_0 l_securedNativeLibraryInterface))
     nil)
        (setf (JR.lexicalField this 'f_securedNativeLibraryInterface) l_securedNativeLibraryInterface)))
  this)

    
(unless (fboundp 'jm_unlock_1) (cl-defgeneric jm_unlock_1 (this p1)))
(cl-defmethod jm_unlock_1 ((this SecuredNativeLibraryHelperWrapper) l_abeClientInformation)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_unlock_1 (JR.lexicalField this 'f_securedNativeLibraryInterface) (jm_getKey_2 (AbKeys.jm_getInstance_0) l_abeClientInformation (jm_getName_0 (JR.lexicalField this 'f_securedNativeLibraryInterface))))))))
(JR.inheritStatics "SecuredNativeLibraryHelperWrapper" "NativeLibraryHelperWrapper")


(JR.classPackage "SecuredNativeLibraryHelperWrapper" "org.allbinary.logic.system.loader")

