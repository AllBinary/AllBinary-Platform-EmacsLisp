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

(defclass BufferedIOUtil (JObject)
  ())

(defun BufferedIOUtil.jnew_0 ()
  (let ((this (make-instance 'BufferedIOUtil)))
    (BufferedIOUtil.jinit_0 this)
    this))

(defun BufferedIOUtil.jinit_0 (this)
  this)

    
(defun BufferedIOUtil.jm_copy_2 (l_backupFile l_backupFileBak)
  (let (l_line l_tmpOut l_tmpIn)
    (cl-block jreturn
        (setf l_line (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (setf l_tmpOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (AbFileNativeUtil.jm_get_1 l_backupFileBak))))
        (setf l_tmpIn (BufferedReader.jnew_1 (FileReader.jnew_1 (AbFileNativeUtil.jm_get_1 l_backupFile))))
        (cl-block jbreak (while (jm_ready_0 l_tmpIn)
                (cl-block jcontinue
            (setf l_line (jm_readLine_0 l_tmpIn))
            (jm_write_3 l_tmpOut l_line 0 (length l_line))
            (jm_newLine_0 l_tmpOut))))
        (jm_flush_0 l_tmpOut))))


(JR.classPackage "BufferedIOUtil" "org.allbinary.logic.io")

