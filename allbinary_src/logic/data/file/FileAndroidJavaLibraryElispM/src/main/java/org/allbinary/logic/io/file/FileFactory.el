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
  ((f_context :initform nil)))

(defvar FileFactory.jcell_SINGLETON :jnone)
(defun FileFactory.jstatic_SINGLETON ()
  (when (eq FileFactory.jcell_SINGLETON :jnone) (setq FileFactory.jcell_SINGLETON nil) (setq FileFactory.jcell_SINGLETON (FileFactory.jnew_1 (jm_getContext_0 (ResourceUtil.jm_getInstance_0)))))
  FileFactory.jcell_SINGLETON)
(defun FileFactory.jset_SINGLETON (value) (setq FileFactory.jcell_SINGLETON value))
(gv-define-simple-setter FileFactory.jstatic_SINGLETON FileFactory.jset_SINGLETON)

    
(defun FileFactory.jnew_1 (l_context)
  (let ((this (make-instance 'FileFactory)))
    (FileFactory.jinit_1 this l_context)
    this))

(defun FileFactory.jinit_1 (this l_context)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_context) l_context)))
  this)

    
(defun FileFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileFactory.jstatic_SINGLETON)))))

    
(unless (fboundp 'jm_isFile_1) (cl-defgeneric jm_isFile_1 (this p1)))
(cl-defmethod jm_isFile_1 ((this FileFactory) l_path)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_openFileInput_1 (JR.lexicalField this 'f_context) l_path)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (FileNotFoundException ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getContext_0) (cl-defgeneric jm_getContext_0 (this)))
(cl-defmethod jm_getContext_0 ((this FileFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_context)))))

    
(unless (fboundp 'jm_getFile_1) (cl-defgeneric jm_getFile_1 (this p1)))
(cl-defmethod jm_getFile_1 ((this FileFactory) l_filePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jm_createAbFileFromRawPath_1 l_filePath)))))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this FileFactory) l_file l_childFilePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFile.jm_createAbFileWithChild_2 l_file l_childFilePath)))))


(JR.classPackage "FileFactory" "org.allbinary.logic.io.file")

