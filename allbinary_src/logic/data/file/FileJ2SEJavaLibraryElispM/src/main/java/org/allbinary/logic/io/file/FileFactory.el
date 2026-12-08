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
;;;; package org.allbinary.logic.io.file

(defclass FileFactory (JObject)
  ())

(defvar FileFactory.jcell_instance :jnone)
(defun FileFactory.jstatic_instance ()
  (when (eq FileFactory.jcell_instance :jnone) (setq FileFactory.jcell_instance nil) (setq FileFactory.jcell_instance (FileFactory.jnew_0)))
  FileFactory.jcell_instance)
(defun FileFactory.jset_instance (value) (setq FileFactory.jcell_instance value))
(gv-define-simple-setter FileFactory.jstatic_instance FileFactory.jset_instance)

(defun FileFactory.jnew_0 ()
  (let ((this (make-instance 'FileFactory)))
    (FileFactory.jinit_0 this)
    this))

(defun FileFactory.jinit_0 (this)
  this)

    
(defun FileFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this FileFactory) l_filePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jm_createAbFileFromRawPath_1 l_filePath)))))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this FileFactory) l_file l_childFilePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jm_createAbFileWithChild_2 l_file l_childFilePath)))))

    
(unless (fboundp 'jm_isFile_1) (cl-defgeneric jm_isFile_1 (this p1)))
(cl-defmethod jm_isFile_1 ((this FileFactory) l_path)
  (let (l_file)
    (cl-block jreturn
        (setf l_file (AbFile.jm_createAbFile_1 l_path))
        (if (jm_exists_0 l_file)
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))


(JR.classPackage "FileFactory" "org.allbinary.logic.io.file")

