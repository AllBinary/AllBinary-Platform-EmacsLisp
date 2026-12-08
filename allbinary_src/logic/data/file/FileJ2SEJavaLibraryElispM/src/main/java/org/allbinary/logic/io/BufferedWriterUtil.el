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

(defclass BufferedWriterUtil (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commonLabels :initform nil)
   (f_REMOVING_OLD :initform nil)))

(defvar BufferedWriterUtil.jcell_instance :jnone)
(defun BufferedWriterUtil.jstatic_instance ()
  (when (eq BufferedWriterUtil.jcell_instance :jnone) (setq BufferedWriterUtil.jcell_instance nil) (setq BufferedWriterUtil.jcell_instance (BufferedWriterUtil.jnew_0)))
  BufferedWriterUtil.jcell_instance)
(defun BufferedWriterUtil.jset_instance (value) (setq BufferedWriterUtil.jcell_instance value))
(gv-define-simple-setter BufferedWriterUtil.jstatic_instance BufferedWriterUtil.jset_instance)

(defun BufferedWriterUtil.jnew_0 ()
  (let ((this (make-instance 'BufferedWriterUtil)))
    (BufferedWriterUtil.jinit_0 this)
    this))

(defun BufferedWriterUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_commonLabels) (CommonLabels.jm_getInstance_0))
    (setf (slot-value this 'f_REMOVING_OLD) "Remove old for overwriting: ")
  this)

    
(defun BufferedWriterUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (BufferedWriterUtil.jstatic_instance)))))

    
(JR.defmethod jm_overwrite_2 ((this BufferedWriterUtil) l_path l_data)
  (JR.overload (list
    (list (lambda ( l_path l_data) 
  (let (l_abFile l_name l_abFileDirectory l_stringBuilder l_result)
    (cl-block jreturn
        (setf l_abFile (AbFile.jm_createAbFile_1 l_path))
        (if (jm_exists_0 l_abFile)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_REMOVING_OLD) l_path) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))
            (jm_delete_0 l_abFile))
            (progn
            (setf l_name (jm_removeNameFromPath_1 (AbPathData.jm_getInstance_0) l_path))
            (setf l_abFileDirectory (AbFile.jm_createAbFile_1 l_name))
            (if (jm_exists_0 l_abFileDirectory)
                (progn
                nil)
                (progn
                (setf l_stringBuilder (StringMaker.jnew_0))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuilder (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE)) (slot-value (JR.lexicalField this 'f_commonLabels) 'f_COLON_SEP)) l_name)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))
                (setf l_result (jm_mkdirs_0 l_abFileDirectory))
                (jm_delete_2 l_stringBuilder 0 (jm_length_0 l_stringBuilder))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 l_stringBuilder (slot-value (JR.lexicalField this 'f_commonLabels) 'f_RESULT_)) l_result)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))))))
        (jm_write_2 this l_abFile l_data)))) (list "S" "S"))
    (list (lambda ( l_abFile l_data) 
  (let (l_name l_abFileDirectory l_stringBuilder l_result)
    (cl-block jreturn
        (if (jm_exists_0 l_abFile)
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.lexicalField this 'f_REMOVING_OLD) (jm_getPath_0 l_abFile)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))
            (jm_delete_0 l_abFile))
            (progn
            (setf l_name (jm_removeNameFromPath_1 (AbPathData.jm_getInstance_0) (jm_getAbsolutePath_0 l_abFile)))
            (setf l_abFileDirectory (AbFile.jm_createAbFile_1 l_name))
            (if (jm_exists_0 l_abFileDirectory)
                (progn
                nil)
                (progn
                (setf l_stringBuilder (StringMaker.jnew_0))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (jm_append_1 l_stringBuilder (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE)) (slot-value (JR.lexicalField this 'f_commonLabels) 'f_COLON_SEP)) l_name)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))
                (setf l_result (jm_mkdirs_0 l_abFileDirectory))
                (jm_delete_2 l_stringBuilder 0 (jm_length_0 l_stringBuilder))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendboolean_1 (jm_append_1 l_stringBuilder (slot-value (JR.lexicalField this 'f_commonLabels) 'f_RESULT_)) l_result)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CREATE))))))
        (jm_write_2 this l_abFile l_data)))) (list "L:AbFile" "S"))) l_path l_data))

    
    
(unless (fboundp 'jm_write_2) (cl-defgeneric jm_write_2 (this p1 p2)))
(cl-defmethod jm_write_2 ((this BufferedWriterUtil) l_abFile l_data)
  (let (l_fileOut)
    (cl-block jreturn
        (setf l_fileOut (BufferedWriter.jnew_1 (FileWriter.jnew_1 (AbFileNativeUtil.jm_get_1 l_abFile))))
        (jm_write_3 l_fileOut l_data 0 (length l_data))
        (jm_newLine_0 l_fileOut)
        (jm_flush_0 l_fileOut))))


(JR.classPackage "BufferedWriterUtil" "org.allbinary.logic.io")

