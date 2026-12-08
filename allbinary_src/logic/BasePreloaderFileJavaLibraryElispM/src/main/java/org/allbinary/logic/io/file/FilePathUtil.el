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

;Used to correct user input for paths
(defclass FilePathUtil (JObject)
  ())

    
(defun FilePathUtil.jnew_0 ()
  (let ((this (make-instance 'FilePathUtil)))
    (FilePathUtil.jinit_0 this)
    this))

(defun FilePathUtil.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun FilePathUtil.jm_adjust_1 (l_path)
  (let (l_abPathData l_stringValidationUtil l_filePathData)
    (cl-block jreturn
        (setf l_abPathData (AbPathData.jm_getInstance_0))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (setf l_filePathData (FilePathData.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_path)
            (progn
            (cl-return-from jreturn (slot-value l_filePathData 'f_PATH_START))))
        (setf l_path (JR.replace l_path (slot-value l_abPathData 'f_SEPARATORCHAR) (slot-value l_filePathData 'f_SEPARATORCHAR)))
        (cl-return-from jreturn l_path))))


(JR.classPackage "FilePathUtil" "org.allbinary.logic.io.file")

