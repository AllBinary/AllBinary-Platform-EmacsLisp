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

(defclass NativeLibraryHelperWrapper (JObject)
  ((f_libraryName :initform nil)
   (f_loader :initform nil)
   (f_anyType :initform nil)))

    
(defun NativeLibraryHelperWrapper.jnew_1 (l_libraryName)
  (let ((this (make-instance 'NativeLibraryHelperWrapper)))
    (NativeLibraryHelperWrapper.jinit_1 this l_libraryName)
    this))

(defun NativeLibraryHelperWrapper.jinit_1 (this l_libraryName)
    
    
    
  (let ()
    (cl-block jreturn
        (jm_setLibraryName_1 this l_libraryName)))
  this)

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this NativeLibraryHelperWrapper))
  (let (l_params l_classes l_myClass l_constructor l_commonStrings l_method)
    (cl-block jreturn
        (setf l_params (JR.newArray nil 1))
        (setf (aref l_params 0) (jm_getLibraryName_0 this))
        (setf l_classes (JR.newArray nil 1))
        (setf (aref l_classes 0) (JR.className (jm_getLibraryName_0 this)))
        (setf (JR.lexicalField this 'f_loader) (NativeLibraryClassLoader.jnew_1 (jm_getClassLoader_0 (JR.className this))))
        (setf l_myClass (jm_loadClass_1 (JR.lexicalField this 'f_loader) "dynamic.NativeLibraryHelper"))
        (setf l_constructor (jm_getConstructor_1 l_myClass l_classes))
        (setf (JR.lexicalField this 'f_anyType) (jm_newInstance_1 l_constructor l_params))
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (setf l_method (jm_getMethod_2 (JR.className (JR.lexicalField this 'f_anyType)) (slot-value l_commonStrings 'f_LOAD) nil))
        (jm_invoke_2 l_method (JR.lexicalField this 'f_anyType) nil))))

    
(unless (fboundp 'jm_unload_0) (cl-defgeneric jm_unload_0 (this)))
(cl-defmethod jm_unload_0 ((this NativeLibraryHelperWrapper))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_anyType) nil)
        (setf (JR.lexicalField this 'f_loader) nil)
        (System.jm_gc_0)
        (System.jm_gc_0))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this NativeLibraryHelperWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.concat "Library: " (JR.str (jm_getLibraryName_0 this)))))))

    
(unless (fboundp 'jm_getLibraryName_0) (cl-defgeneric jm_getLibraryName_0 (this)))
(cl-defmethod jm_getLibraryName_0 ((this NativeLibraryHelperWrapper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_libraryName)))))

    
(unless (fboundp 'jm_setLibraryName_1) (cl-defgeneric jm_setLibraryName_1 (this p1)))
(cl-defmethod jm_setLibraryName_1 ((this NativeLibraryHelperWrapper) l_libraryName)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_libraryName) l_libraryName))))


(JR.classPackage "NativeLibraryHelperWrapper" "org.allbinary.logic.system.loader")

