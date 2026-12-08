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
(defclass PathUtil (JObject)
  ((f_abPathData :initform nil)
   (f_filePathData :initform nil)))

(defvar PathUtil.jcell_instance :jnone)
(defun PathUtil.jstatic_instance ()
  (when (eq PathUtil.jcell_instance :jnone) (setq PathUtil.jcell_instance nil) (setq PathUtil.jcell_instance (PathUtil.jnew_0)))
  PathUtil.jcell_instance)
(defun PathUtil.jset_instance (value) (setq PathUtil.jcell_instance value))
(gv-define-simple-setter PathUtil.jstatic_instance PathUtil.jset_instance)

    
(defun PathUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PathUtil.jstatic_instance)))))

    
(defun PathUtil.jnew_0 ()
  (let ((this (make-instance 'PathUtil)))
    (PathUtil.jinit_0 this)
    this))

(defun PathUtil.jinit_0 (this)
    (setf (slot-value this 'f_abPathData) (AbPathData.jm_getInstance_0))
    (setf (slot-value this 'f_filePathData) (FilePathData.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getExtensionWithAbFilePath_1) (cl-defgeneric jm_getExtensionWithAbFilePath_1 (this p1)))
(cl-defmethod jm_getExtensionWithAbFilePath_1 ((this PathUtil) l_abFilePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getExtension_1 (JR.lexicalField this 'f_abPathData) (jm_toString_0 l_abFilePath))))))

    
(unless (fboundp 'jm_getExtensionWithAbPath_1) (cl-defgeneric jm_getExtensionWithAbPath_1 (this p1)))
(cl-defmethod jm_getExtensionWithAbPath_1 ((this PathUtil) l_abPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getExtension_1 (JR.lexicalField this 'f_abPathData) (jm_toString_0 l_abPath))))))

    
(unless (fboundp 'jm_getWithoutExtensionWithAbFilePath_1) (cl-defgeneric jm_getWithoutExtensionWithAbFilePath_1 (this p1)))
(cl-defmethod jm_getWithoutExtensionWithAbFilePath_1 ((this PathUtil) l_abFilePath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWithoutExtension_1 this (jm_toString_0 l_abFilePath))))))

    
(unless (fboundp 'jm_getWithoutExtensionWithAbPath_1) (cl-defgeneric jm_getWithoutExtensionWithAbPath_1 (this p1)))
(cl-defmethod jm_getWithoutExtensionWithAbPath_1 ((this PathUtil) l_abPath)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWithoutExtension_1 this (jm_toString_0 l_abPath))))))

    
(unless (fboundp 'jm_getWithoutExtension_1) (cl-defgeneric jm_getWithoutExtension_1 (this p1)))
(cl-defmethod jm_getWithoutExtension_1 ((this PathUtil) l_filePath)
  (let (l_indexOfFileExtensionDelmiter l_pathWithoutExtension)
    (cl-block jreturn
        (setf l_indexOfFileExtensionDelmiter (jm_getExtensionIndex_1 (JR.lexicalField this 'f_abPathData) l_filePath))
        (setf l_pathWithoutExtension l_filePath)
        (if (>= l_indexOfFileExtensionDelmiter 0)
            (progn
            (setf l_pathWithoutExtension (JR.substring l_filePath 0 l_indexOfFileExtensionDelmiter))))
        (cl-return-from jreturn l_pathWithoutExtension))))

    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this PathUtil) l_path)
  (let ()
    (cl-block jreturn
        (if (jm_isValidStart_1 this l_path)
            (progn
            (if (jm_isValidEnd_1 this l_path)
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isValidStart_1) (cl-defgeneric jm_isValidStart_1 (this p1)))
(cl-defmethod jm_isValidStart_1 ((this PathUtil) l_path)
  (let ()
    (cl-block jreturn
        (if (or (= (JR.charAt l_path 0) (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR)) (= (JR.charAt l_path 0) ?\.))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isValidEnd_1) (cl-defgeneric jm_isValidEnd_1 (this p1)))
(cl-defmethod jm_isValidEnd_1 ((this PathUtil) l_path)
  (let (l_stringValidationUtil)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_path)
            (progn
            (cl-return-from jreturn nil)))
        (if (= (JR.charAt l_path (JR.i32 (- (length l_path) 1))) (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_adjustStart_1) (cl-defgeneric jm_adjustStart_1 (this p1)))
(cl-defmethod jm_adjustStart_1 ((this PathUtil) l_path)
  (let ()
    (cl-block jreturn
        (if (not (jm_isValidStart_1 this l_path))
            (progn
            (setf l_path (JR.concat (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR) l_path))))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_adjustEnd_1) (cl-defgeneric jm_adjustEnd_1 (this p1)))
(cl-defmethod jm_adjustEnd_1 ((this PathUtil) l_path)
  (let ()
    (cl-block jreturn
        (if (not (jm_isValidEnd_1 this l_path))
            (progn
            (setf l_path (JR.concat l_path (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR)))))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_adjust_1) (cl-defgeneric jm_adjust_1 (this p1)))
(cl-defmethod jm_adjust_1 ((this PathUtil) l_path)
  (let (l_stringValidationUtil)
    (cl-block jreturn
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (if (jm_isEmpty_1 l_stringValidationUtil l_path)
            (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR))))
        (if (>= (JR.indexOf l_path (JR.unescape "\\\\")) 0)
            (progn
            (setf l_path (JR.replace l_path 92 (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR)))))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_removeNameFromPath_1) (cl-defgeneric jm_removeNameFromPath_1 (this p1)))
(cl-defmethod jm_removeNameFromPath_1 ((this PathUtil) l_path)
  (let (l_endIndex l_pathWithoutName)
    (cl-block jreturn
        (setf l_endIndex (JR.lastIndexOf l_path (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR)))
        (if (< l_endIndex 0)
            (progn
            (setf l_endIndex (JR.lastIndexOf l_path (slot-value (JR.lexicalField this 'f_filePathData) 'f_SEPARATORCHAR)))))
        (if (< l_endIndex 0)
            (progn
            (cl-return-from jreturn (AbPath.jm_createAbPath_0))))
        (if (= (length l_path) (JR.i32 (+ l_endIndex 1)))
            (progn
            (cl-return-from jreturn (jm_removeNameFromPath_1 this (JR.substring l_path 0 (JR.i32 (- l_endIndex 1))))))
            (progn
            (setf l_pathWithoutName (JR.substring l_path 0 l_endIndex))
            (cl-return-from jreturn (AbPath.jnew_2 l_pathWithoutName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))))


(JR.classPackage "PathUtil" "org.allbinary.logic.io.path")

