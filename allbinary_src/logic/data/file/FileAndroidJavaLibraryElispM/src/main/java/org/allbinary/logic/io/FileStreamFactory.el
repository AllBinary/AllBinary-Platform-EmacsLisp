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
;;;; package org.allbinary.logic.io

(defclass FileStreamFactory (JObject)
  ((f_context :initform nil)))

(defvar FileStreamFactory.jcell_SINGLETON :jnone)
(defun FileStreamFactory.jstatic_SINGLETON ()
  (when (eq FileStreamFactory.jcell_SINGLETON :jnone) (setq FileStreamFactory.jcell_SINGLETON nil) (setq FileStreamFactory.jcell_SINGLETON (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  FileStreamFactory.jcell_SINGLETON)
(defun FileStreamFactory.jset_SINGLETON (value) (setq FileStreamFactory.jcell_SINGLETON value))
(gv-define-simple-setter FileStreamFactory.jstatic_SINGLETON FileStreamFactory.jset_SINGLETON)

    
(defun FileStreamFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (FileStreamFactory.jstatic_SINGLETON) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (FileStreamFactory.jstatic_SINGLETON) (FileStreamFactory.jnew_1 (jm_getContext_0 (ResourceUtil.jm_getInstance_0))))))
        (cl-return-from jreturn (FileStreamFactory.jstatic_SINGLETON)))))

    
(defun FileStreamFactory.jnew_1 (l_context)
  (let ((this (make-instance 'FileStreamFactory)))
    (FileStreamFactory.jinit_1 this l_context)
    this))

(defun FileStreamFactory.jinit_1 (this l_context)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_context) l_context)))
  this)

    
(unless (fboundp 'jm_getFileInputStreamInstance_2) (cl-defgeneric jm_getFileInputStreamInstance_2 (this p1 p2)))
(cl-defmethod jm_getFileInputStreamInstance_2 ((this FileStreamFactory) l_path l_fileName)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileInputStream.jnew_1 (jm_openFileInput_1 (jm_getContext_0 this) l_fileName))))))

    
(unless (fboundp 'jm_getFileOutputStreamInstance_2) (cl-defgeneric jm_getFileOutputStreamInstance_2 (this p1 p2)))
(cl-defmethod jm_getFileOutputStreamInstance_2 ((this FileStreamFactory) l_path l_fileName)
  (let (l_context)
    (cl-block jreturn
        (setf l_context (jm_getContext_0 this))
        (jm_deleteFile_1 l_context l_fileName)
        (cl-return-from jreturn (AbFileOutputStream.jnew_1 (jm_openFileOutput_2 l_context l_fileName 0))))))

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this FileStreamFactory) l_path l_fileName)
  (let ()
    (cl-block jreturn
        (jm_deleteFile_1 (jm_getContext_0 this) l_fileName))))

    
(unless (fboundp 'jm_getContext_0) (cl-defgeneric jm_getContext_0 (this)))
(cl-defmethod jm_getContext_0 ((this FileStreamFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_context)))))


(JR.classPackage "FileStreamFactory" "org.allbinary.logic.io")

