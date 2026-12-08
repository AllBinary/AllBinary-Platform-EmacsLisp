;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass FileUtil2 (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_streamUtil :initform nil)))

(defvar FileUtil2.jcell_instance :jnone)
(defun FileUtil2.jstatic_instance ()
  (when (eq FileUtil2.jcell_instance :jnone) (setq FileUtil2.jcell_instance nil) (setq FileUtil2.jcell_instance (FileUtil2.jnew_0)))
  FileUtil2.jcell_instance)
(defun FileUtil2.jset_instance (value) (setq FileUtil2.jcell_instance value))
(gv-define-simple-setter FileUtil2.jstatic_instance FileUtil2.jset_instance)

    
(defun FileUtil2.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (FileUtil2.jstatic_instance)))))

    
(defun FileUtil2.jnew_0 ()
  (let ((this (make-instance 'FileUtil2)))
    (FileUtil2.jinit_0 this)
    this))

(defun FileUtil2.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_streamUtil) (StreamUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_loadFileAsList_3) (cl-defgeneric jm_loadFileAsList_3 (this p1 p2 p3)))
(cl-defmethod jm_loadFileAsList_3 ((this FileUtil2) l_file l_max l_byteArray1)
  (let (l_inputStream)
    (cl-block jreturn
        (setf l_inputStream nil)
        (condition-case jcaught (progn
            (setf l_inputStream (AbFileInputStream.jm_createFromAbFile_1 l_file))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (jm_loadFileAsList_3 (SimpleFileUtil.jm_getInstance_0) l_inputStream l_max l_byteArray1)))))


(JR.classPackage "FileUtil2" "org.allbinary.logic.io.file")

