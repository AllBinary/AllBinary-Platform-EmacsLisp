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
;;;; package dynamic

(defclass NativeLibraryHelper (JObject)
  ((f_library :initform nil)))

    
(defun NativeLibraryHelper.jnew_1 (l_library)
  (let ((this (make-instance 'NativeLibraryHelper)))
    (NativeLibraryHelper.jinit_1 this l_library)
    this))

(defun NativeLibraryHelper.jinit_1 (this l_library)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_library) l_library)))
  this)

    
(unless (fboundp 'jm_load_0) (cl-defgeneric jm_load_0 (this)))
(cl-defmethod jm_load_0 ((this NativeLibraryHelper))
  (let ()
    (cl-block jreturn
        (System.jm_loadLibrary_1 (JR.lexicalField this 'f_library)))))


(JR.classPackage "NativeLibraryHelper" "dynamic")

