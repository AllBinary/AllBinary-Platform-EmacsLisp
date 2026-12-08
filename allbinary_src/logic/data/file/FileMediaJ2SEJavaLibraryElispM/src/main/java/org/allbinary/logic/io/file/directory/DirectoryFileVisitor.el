;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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

(defclass DirectoryFileVisitor (JObject)
  ())

(JR.registerInterfaces (quote DirectoryFileVisitor) (quote (VisitorInterface FileFilter )))

    
(defun DirectoryFileVisitor.jnew_0 ()
  (let ((this (make-instance 'DirectoryFileVisitor)))
    (DirectoryFileVisitor.jinit_0 this)
    this))

(defun DirectoryFileVisitor.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_accept_1) (cl-defgeneric jm_accept_1 (this p1)))
(cl-defmethod jm_accept_1 ((this DirectoryFileVisitor) l_arg0)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_booleanValue_0 (jm_visit_1 this l_arg0))))))

    
(unless (fboundp 'jm_visit_1) (cl-defgeneric jm_visit_1 (this p1)))
(cl-defmethod jm_visit_1 ((this DirectoryFileVisitor) l_anyType)
  (let (l_file l_index l_aFile)
    (cl-block jreturn
        (setf l_file l_anyType)
        (setf l_index 1)
        (setf l_aFile (jm_getParentFile_0 l_file))
        (cl-block jbreak (while (not (null (setf l_aFile (jm_getParentFile_0 l_aFile))))
                (cl-block jcontinue
            (setf l_index (JR.i32 (+ l_index 1))))))
        (if (and (jm_isDirectory_0 l_file) (< l_index 5))
            (progn
            (cl-return-from jreturn t)))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "DirectoryFileVisitor" "VisitorInterface")
(JR.inheritStatics "DirectoryFileVisitor" "FileFilter")


(JR.classPackage "DirectoryFileVisitor" "org.allbinary.logic.io.file.directory")

