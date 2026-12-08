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

(defclass DataOutputStreamFactory (JObject)
  ())

(defvar DataOutputStreamFactory.jcell_instance :jnone)
(defun DataOutputStreamFactory.jstatic_instance ()
  (when (eq DataOutputStreamFactory.jcell_instance :jnone) (setq DataOutputStreamFactory.jcell_instance nil) (setq DataOutputStreamFactory.jcell_instance (DataOutputStreamFactory.jnew_0)))
  DataOutputStreamFactory.jcell_instance)
(defun DataOutputStreamFactory.jset_instance (value) (setq DataOutputStreamFactory.jcell_instance value))
(gv-define-simple-setter DataOutputStreamFactory.jstatic_instance DataOutputStreamFactory.jset_instance)

(defun DataOutputStreamFactory.jnew_0 ()
  (let ((this (make-instance 'DataOutputStreamFactory)))
    (DataOutputStreamFactory.jinit_0 this)
    this))

(defun DataOutputStreamFactory.jinit_0 (this)
  this)

    
(defun DataOutputStreamFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DataOutputStreamFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_getInstanceForAbFile_1) (cl-defgeneric jm_getInstanceForAbFile_1 (this p1)))
(cl-defmethod jm_getInstanceForAbFile_1 ((this DataOutputStreamFactory) l_file)
  (let (l_idFileOutputStream l_idOutData)
    (cl-block jreturn
        (setf l_idFileOutputStream (AbFileOutputStream.jm_createFromAbFile_1 l_file))
        (setf l_idOutData (AbDataOutputStream.jnew_1 l_idFileOutputStream))
        (cl-return-from jreturn l_idOutData))))

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this DataOutputStreamFactory) l_filePath l_fileName)
  (let (l_fileStreamFactory l_fileOutputStream l_idOutData)
    (cl-block jreturn
        (setf l_fileStreamFactory (FileStreamFactory.jm_getInstance_0))
        (setf l_fileOutputStream (jm_getFileOutputStreamInstance_2 l_fileStreamFactory l_filePath l_fileName))
        (setf l_idOutData (AbDataOutputStream.jnew_1 l_fileOutputStream))
        (cl-return-from jreturn l_idOutData))))


(JR.classPackage "DataOutputStreamFactory" "org.allbinary.logic.io")

