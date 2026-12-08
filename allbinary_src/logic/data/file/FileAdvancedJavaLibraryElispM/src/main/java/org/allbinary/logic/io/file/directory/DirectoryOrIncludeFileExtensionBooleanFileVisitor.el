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
;;;; package org.allbinary.logic.io.file.directory

(defclass DirectoryOrIncludeFileExtensionBooleanFileVisitor (IncludeFileExtensionsBooleanFileVisitor)
  ((f_includesString :initform nil)))

    
(defun DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_1 (l_filterStringBasicArrayList)
  (let ((this (make-instance 'DirectoryOrIncludeFileExtensionBooleanFileVisitor)))
    (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_1 this l_filterStringBasicArrayList)
    this))

(defun DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_1 (this l_filterStringBasicArrayList)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IncludeFileExtensionsBooleanFileVisitor" 1 this l_filterStringBasicArrayList)
     nil)
        (setf (JR.lexicalField this 'f_includesString) nil)))
  this)

    
(defun DirectoryOrIncludeFileExtensionBooleanFileVisitor.jnew_2 (l_filterStringBasicArrayList l_includesString)
  (let ((this (make-instance 'DirectoryOrIncludeFileExtensionBooleanFileVisitor)))
    (DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_2 this l_filterStringBasicArrayList l_includesString)
    this))

(defun DirectoryOrIncludeFileExtensionBooleanFileVisitor.jinit_2 (this l_filterStringBasicArrayList l_includesString)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "IncludeFileExtensionsBooleanFileVisitor" 1 this l_filterStringBasicArrayList)
     nil)
        (setf (JR.lexicalField this 'f_includesString) l_includesString)))
  this)

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this DirectoryOrIncludeFileExtensionBooleanFileVisitor) l_file)
  (if (or (and l_file (with-no-warnings (cl-next-method-p)) (cl-find-class 'AbFile) (not (JR.instanceOf l_file 'AbFile)))) (cl-call-next-method)
  (let ()
    (cl-block jreturn
        (if (jm_isDirectory_0 l_file)
            (progn
            (cl-return-from jreturn t)))
        (if (or (null (JR.lexicalField this 'f_includesString)) (>= (jm_indexOf_1 (jm_getAbsolutePath_0 l_file) (JR.lexicalField this 'f_includesString)) 0))
            (progn
            (cl-return-from jreturn (JR.superCall (quote IncludeFileExtensionsBooleanFileVisitor) (function jm_visit_1) this l_file)))
            (progn
            (cl-return-from jreturn nil)))))))
(JR.inheritStatics "DirectoryOrIncludeFileExtensionBooleanFileVisitor" "IncludeFileExtensionsBooleanFileVisitor")


(JR.classPackage "DirectoryOrIncludeFileExtensionBooleanFileVisitor" "org.allbinary.logic.io.file.directory")

