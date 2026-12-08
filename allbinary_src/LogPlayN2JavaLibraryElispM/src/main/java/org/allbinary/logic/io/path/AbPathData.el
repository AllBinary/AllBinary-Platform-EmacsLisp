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
;;;; package org.allbinary.logic.io.path

;Used to correct user input for paths
(defclass AbPathData (JObject)
  ((f_EXTENSION_SEP :initform nil)
   (f_SEPARATORCHAR :initform 0)
   (f_SEPARATOR :initform nil)))

(defvar AbPathData.jcell_instance :jnone)
(defun AbPathData.jstatic_instance ()
  (when (eq AbPathData.jcell_instance :jnone) (setq AbPathData.jcell_instance nil) (setq AbPathData.jcell_instance (AbPathData.jnew_0)))
  AbPathData.jcell_instance)
(defun AbPathData.jset_instance (value) (setq AbPathData.jcell_instance value))
(gv-define-simple-setter AbPathData.jstatic_instance AbPathData.jset_instance)

    
(defun AbPathData.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPathData.jstatic_instance)))))

    
(defun AbPathData.jnew_0 ()
  (let ((this (make-instance 'AbPathData)))
    (AbPathData.jinit_0 this)
    this))

(defun AbPathData.jinit_0 (this)
    (setf (slot-value this 'f_EXTENSION_SEP) (slot-value (CommonSeps.jm_getInstance_0) 'f_PERIOD))
    (setf (slot-value this 'f_SEPARATORCHAR) ?\/)
    (setf (slot-value this 'f_SEPARATOR) (slot-value (CommonSeps.jm_getInstance_0) 'f_FORWARD_SLASH))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getExtensionIndex_1) (cl-defgeneric jm_getExtensionIndex_1 (this p1)))
(cl-defmethod jm_getExtensionIndex_1 ((this AbPathData) l_filePath)
  (let (l_indexOfFileExtensionDelmiter l_indexOfLatDelimiter)
    (cl-block jreturn
        (setf l_indexOfFileExtensionDelmiter (JR.lastIndexOf l_filePath (JR.lexicalField this 'f_EXTENSION_SEP)))
        (setf l_indexOfLatDelimiter (JR.lastIndexOf l_filePath (JR.lexicalField this 'f_SEPARATORCHAR)))
        (if (< l_indexOfFileExtensionDelmiter 0)
            (progn
            (cl-return-from jreturn (JR.i32 (- 1)))))
        (if (< l_indexOfFileExtensionDelmiter l_indexOfLatDelimiter)
            (progn
            (cl-return-from jreturn (JR.i32 (- 1)))))
        (cl-return-from jreturn l_indexOfFileExtensionDelmiter))))

    
(unless (fboundp 'jm_getExtensionWithDot_1) (cl-defgeneric jm_getExtensionWithDot_1 (this p1)))
(cl-defmethod jm_getExtensionWithDot_1 ((this AbPathData) l_filePath)
  (let (l_indexOfFileExtensionDelmiter l_extension)
    (cl-block jreturn
        (setf l_indexOfFileExtensionDelmiter (jm_getExtensionIndex_1 this l_filePath))
        (setf l_extension (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (>= l_indexOfFileExtensionDelmiter 0)
            (progn
            (setf l_extension (JR.substring l_filePath l_indexOfFileExtensionDelmiter))))
        (cl-return-from jreturn l_extension))))

    
(unless (fboundp 'jm_getExtension_1) (cl-defgeneric jm_getExtension_1 (this p1)))
(cl-defmethod jm_getExtension_1 ((this AbPathData) l_filePath)
  (let (l_indexOfFileExtensionDelmiter l_extension)
    (cl-block jreturn
        (setf l_indexOfFileExtensionDelmiter (jm_getExtensionIndex_1 this l_filePath))
        (setf l_extension (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (>= l_indexOfFileExtensionDelmiter 0)
            (progn
            (setf l_extension (JR.substring l_filePath (JR.i32 (+ l_indexOfFileExtensionDelmiter 1))))))
        (cl-return-from jreturn l_extension))))

    
(unless (fboundp 'jm_getNameFromPath_1) (cl-defgeneric jm_getNameFromPath_1 (this p1)))
(cl-defmethod jm_getNameFromPath_1 ((this AbPathData) l_path)
  (let (l_endIndex l_categoryName)
    (cl-block jreturn
        (setf l_endIndex (JR.lastIndexOf l_path (JR.lexicalField this 'f_SEPARATORCHAR)))
        (if (< l_endIndex 0)
            (progn
            (setf l_endIndex (JR.lastIndexOf l_path (slot-value (FilePathData.jm_getInstance_0) 'f_SEPARATORCHAR)))))
        (if (< l_endIndex 0)
            (progn
            (cl-return-from jreturn l_path)))
        (if (= (length l_path) (JR.i32 (+ l_endIndex 1)))
            (progn
            (setf l_categoryName (JR.substring l_path 0 l_endIndex))
            (cl-return-from jreturn (jm_getNameFromPath_1 this l_categoryName)))
            (progn
            (setf l_categoryName (JR.substring l_path (JR.i32 (+ l_endIndex 1))))
            (cl-return-from jreturn l_categoryName))))))

    
(unless (fboundp 'jm_removeNameFromPath_1) (cl-defgeneric jm_removeNameFromPath_1 (this p1)))
(cl-defmethod jm_removeNameFromPath_1 ((this AbPathData) l_path)
  (let (l_endIndex l_pathWithoutName)
    (cl-block jreturn
        (setf l_endIndex (JR.lastIndexOf l_path (JR.lexicalField this 'f_SEPARATORCHAR)))
        (if (< l_endIndex 0)
            (progn
            (setf l_endIndex (JR.lastIndexOf l_path (slot-value (FilePathData.jm_getInstance_0) 'f_SEPARATORCHAR)))))
        (if (< l_endIndex 0)
            (progn
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))
        (if (= (length l_path) (JR.i32 (+ l_endIndex 1)))
            (progn
            (cl-return-from jreturn (jm_removeNameFromPath_1 this (JR.substring l_path 0 (JR.i32 (- l_endIndex 1))))))
            (progn
            (setf l_pathWithoutName (JR.substring l_path 0 l_endIndex))
            (cl-return-from jreturn l_pathWithoutName))))))


(JR.classPackage "AbPathData" "org.allbinary.logic.io.path")

