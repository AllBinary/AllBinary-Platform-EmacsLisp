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

(defclass DirectoryBooleanFileVisitor (JObject)
  ())

(JR.registerInterfaces (quote DirectoryBooleanFileVisitor) (quote (VisitorInterface )))

    
(defun DirectoryBooleanFileVisitor.jnew_0 ()
  (let ((this (make-instance 'DirectoryBooleanFileVisitor)))
    (DirectoryBooleanFileVisitor.jinit_0 this)
    this))

(defun DirectoryBooleanFileVisitor.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_visit_1 ((this DirectoryBooleanFileVisitor) l_anyType)
  (JR.overload (list
    (list (lambda ( l_anyType) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_visit_1 this l_anyType))))) (list "L:Any"))
    (list (lambda ( l_file) 
  (let ()
    (cl-block jreturn
        (if (jm_isDirectory_0 l_file)
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil)))) (list "L:AbFile"))) l_anyType))

    (JR.inheritStatics "DirectoryBooleanFileVisitor" "VisitorInterface")


(JR.classPackage "DirectoryBooleanFileVisitor" "org.allbinary.logic.io.file.directory")

