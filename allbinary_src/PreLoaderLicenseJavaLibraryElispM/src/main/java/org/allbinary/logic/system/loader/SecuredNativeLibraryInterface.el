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

(defclass SecuredNativeLibraryInterface (JObject)
  ())

(defun SecuredNativeLibraryInterface.jnew_0 ()
  (let ((this (make-instance 'SecuredNativeLibraryInterface)))
    (SecuredNativeLibraryInterface.jinit_0 this)
    this))

(defun SecuredNativeLibraryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this SecuredNativeLibraryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "load")))

    
(unless (fboundp 'jm_unload_0) (cl-defgeneric jm_unload_0 (this)))
(cl-defmethod jm_unload_0 ((this SecuredNativeLibraryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "unload")))

    
(unless (fboundp 'jm_unlock_1) (cl-defgeneric jm_unlock_1 (this p1)))
(cl-defmethod jm_unlock_1 ((this SecuredNativeLibraryInterface) l_key)
  (JR.throw (JR.newException "AbstractMethodError" "unlock")))

    
(unless (fboundp 'jm_getLibraryName_0) (cl-defgeneric jm_getLibraryName_0 (this)))
(cl-defmethod jm_getLibraryName_0 ((this SecuredNativeLibraryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getLibraryName")))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this SecuredNativeLibraryInterface))
  (JR.throw (JR.newException "AbstractMethodError" "getName")))


(JR.classPackage "SecuredNativeLibraryInterface" "org.allbinary.logic.system.loader")

