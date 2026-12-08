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

(defclass BufferedLineReader (JObject)
  ((f_tmpIn :initform nil)))

    
(defun BufferedLineReader.jnew_1 (l_file)
  (let ((this (make-instance 'BufferedLineReader)))
    (BufferedLineReader.jinit_1 this l_file)
    this))

(defun BufferedLineReader.jinit_1 (this l_file)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_tmpIn) (BufferedReader.jnew_1 (FileReader.jnew_1 (AbFileNativeUtil.jm_get_1 l_file))))))
  this)

    
(unless (fboundp 'jm_readUpToLines_1) (cl-defgeneric jm_readUpToLines_1 (this p1)))
(cl-defmethod jm_readUpToLines_1 ((this BufferedLineReader) l_readAheadIndex)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_readLine_0) (cl-defgeneric jm_readLine_0 (this)))
(cl-defmethod jm_readLine_0 ((this BufferedLineReader))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_readLine_0 (JR.lexicalField this 'f_tmpIn))))))

    
(unless (fboundp 'jm_ready_0) (cl-defgeneric jm_ready_0 (this)))
(cl-defmethod jm_ready_0 ((this BufferedLineReader))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_ready_0 (JR.lexicalField this 'f_tmpIn))))))

    
(unless (fboundp 'jm_getSize_0) (cl-defgeneric jm_getSize_0 (this)))
(cl-defmethod jm_getSize_0 ((this BufferedLineReader))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_getCurrent_0) (cl-defgeneric jm_getCurrent_0 (this)))
(cl-defmethod jm_getCurrent_0 ((this BufferedLineReader))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))


(JR.classPackage "BufferedLineReader" "org.allbinary.logic.io")

