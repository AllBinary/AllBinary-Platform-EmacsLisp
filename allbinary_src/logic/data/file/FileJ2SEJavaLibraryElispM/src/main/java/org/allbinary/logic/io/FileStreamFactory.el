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
  ())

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
            (setf (FileStreamFactory.jstatic_SINGLETON) (FileStreamFactory.jnew_0))))
        (cl-return-from jreturn (FileStreamFactory.jstatic_SINGLETON)))))

    
(defun FileStreamFactory.jnew_0 ()
  (let ((this (make-instance 'FileStreamFactory)))
    (FileStreamFactory.jinit_0 this)
    this))

(defun FileStreamFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFileInputStreamInstance_2) (cl-defgeneric jm_getFileInputStreamInstance_2 (this p1 p2)))
(cl-defmethod jm_getFileInputStreamInstance_2 ((this FileStreamFactory) l_path l_fileName)
  (let (l_FILEABPATH l_file)
    (cl-block jreturn
        (setf l_FILEABPATH (AbPath.jnew_2 l_path l_fileName))
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
        (cl-return-from jreturn (AbFileInputStream.jm_createFromAbFile_1 l_file)))))

    
(unless (fboundp 'jm_getFileOutputStreamInstance_2) (cl-defgeneric jm_getFileOutputStreamInstance_2 (this p1 p2)))
(cl-defmethod jm_getFileOutputStreamInstance_2 ((this FileStreamFactory) l_path l_fileName)
  (let (l_FILEABPATH l_file)
    (cl-block jreturn
        (setf l_FILEABPATH (AbPath.jnew_2 l_path l_fileName))
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
        (if (jm_exists_0 l_file)
            (progn
            (jm_delete_0 l_file)
            (jm_createNewFile_0 l_file)))
        (cl-return-from jreturn (AbFileOutputStream.jm_createFromAbFile_1 l_file)))))

    
(unless (fboundp 'jm_delete_2) (cl-defgeneric jm_delete_2 (this p1 p2)))
(cl-defmethod jm_delete_2 ((this FileStreamFactory) l_path l_fileName)
  (let (l_FILEABPATH l_file)
    (cl-block jreturn
        (setf l_FILEABPATH (AbPath.jnew_2 l_path l_fileName))
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
        (jm_delete_0 l_file))))


(JR.classPackage "FileStreamFactory" "org.allbinary.logic.io")

