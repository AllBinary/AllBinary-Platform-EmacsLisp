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
;;;; package org.allbinary.logic.io.file.path

;Used to correct user input for paths
(defclass AbPathUtilOld (JObject)
  ((f_logUtil :initform nil)
   (f_abPathData :initform nil)
   (f_filePathData :initform nil)))

(defvar AbPathUtilOld.jcell_instance :jnone)
(defun AbPathUtilOld.jstatic_instance ()
  (when (eq AbPathUtilOld.jcell_instance :jnone) (setq AbPathUtilOld.jcell_instance nil) (setq AbPathUtilOld.jcell_instance (AbPathUtilOld.jnew_0)))
  AbPathUtilOld.jcell_instance)
(defun AbPathUtilOld.jset_instance (value) (setq AbPathUtilOld.jcell_instance value))
(gv-define-simple-setter AbPathUtilOld.jstatic_instance AbPathUtilOld.jset_instance)

(defvar AbPathUtilOld.jcell_MIN :jnone)
(defun AbPathUtilOld.jstatic_MIN ()
  (when (eq AbPathUtilOld.jcell_MIN :jnone) (setq AbPathUtilOld.jcell_MIN 0) (setq AbPathUtilOld.jcell_MIN 4))
  AbPathUtilOld.jcell_MIN)
(defun AbPathUtilOld.jset_MIN (value) (setq AbPathUtilOld.jcell_MIN value))
(gv-define-simple-setter AbPathUtilOld.jstatic_MIN AbPathUtilOld.jset_MIN)

    
(defun AbPathUtilOld.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbPathUtilOld.jstatic_instance)))))

    
(defun AbPathUtilOld.jnew_0 ()
  (let ((this (make-instance 'AbPathUtilOld)))
    (AbPathUtilOld.jinit_0 this)
    this))

(defun AbPathUtilOld.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abPathData) (AbPathData.jm_getInstance_0))
    (setf (slot-value this 'f_filePathData) (FilePathData.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getExtension_1 ((this AbPathUtilOld) l_abFilePath)
  (JR.overload (list
    (list (lambda ( l_abFilePath) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getExtension_1 this (jm_toString_0 l_abFilePath)))))) (list "L:AbFilePath"))
    (list (lambda ( l_abPath) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getExtension_1 this (jm_toString_0 l_abPath)))))) (list "L:AbPath"))
    (list (lambda ( l_filePath) 
  (let (l_beginIndex l_extension)
    (cl-block jreturn
        (if (< (length l_filePath) (AbPathUtilOld.jstatic_MIN))
            (progn
            (JR.throw (JR.newException "Exception" "Could not be a file path since its less that 4 characters"))))
        (setf l_beginIndex (JR.i32 (- (length l_filePath) (AbPathUtilOld.jstatic_MIN))))
        (setf l_extension (JR.substring l_filePath (JR.i32 (+ l_beginIndex 1))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "FileExtension: " l_extension) this "getExtension()")))
        (cl-return-from jreturn l_extension)))) (list "S"))) l_abFilePath))

    
    
    
(JR.defmethod jm_getWithoutExtension_1 ((this AbPathUtilOld) l_abFilePath)
  (JR.overload (list
    (list (lambda ( l_abFilePath) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWithoutExtension_1 this (jm_toString_0 l_abFilePath)))))) (list "L:AbFilePath"))
    (list (lambda ( l_abPath) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getWithoutExtension_1 this (jm_toString_0 l_abPath)))))) (list "L:AbPath"))
    (list (lambda ( l_filePath) 
  (let (l_endIndex l_pathWithoutExtension)
    (cl-block jreturn
        (if (< (length l_filePath) (AbPathUtilOld.jstatic_MIN))
            (progn
            (JR.throw (JR.newException "Exception" "Could not be a file path since its less that 4 characters"))))
        (setf l_endIndex (JR.i32 (- (length l_filePath) (AbPathUtilOld.jstatic_MIN))))
        (setf l_pathWithoutExtension (JR.substring l_filePath 0 l_endIndex))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "FileWithoutExtension: " l_pathWithoutExtension) this "getWithoutExtension()")))
        (cl-return-from jreturn l_pathWithoutExtension)))) (list "S"))) l_abFilePath))

    
    
    
(unless (fboundp 'jm_isValid_1) (cl-defgeneric jm_isValid_1 (this p1)))
(cl-defmethod jm_isValid_1 ((this AbPathUtilOld) l_path)
  (let ()
    (cl-block jreturn
        (if (jm_isValidStart_1 this l_path)
            (progn
            (if (jm_isValidEnd_1 this l_path)
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_isValidStart_1) (cl-defgeneric jm_isValidStart_1 (this p1)))
(cl-defmethod jm_isValidStart_1 ((this AbPathUtilOld) l_path)
  (let ()
    (cl-block jreturn
        (if (= (JR.charAt l_path 0) (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_isValidEnd_1) (cl-defgeneric jm_isValidEnd_1 (this p1)))
(cl-defmethod jm_isValidEnd_1 ((this AbPathUtilOld) l_path)
  (let ()
    (cl-block jreturn
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_path)
            (progn
            (cl-return-from jreturn nil)))
        (if (= (JR.charAt l_path (JR.i32 (- (length l_path) 1))) (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR))
            (progn
            (cl-return-from jreturn t))
            (progn
            (cl-return-from jreturn nil))))))

    
(unless (fboundp 'jm_adjustStart_1) (cl-defgeneric jm_adjustStart_1 (this p1)))
(cl-defmethod jm_adjustStart_1 ((this AbPathUtilOld) l_path)
  (let ()
    (cl-block jreturn
        (if (not (jm_isValidStart_1 this l_path))
            (progn
            (setf l_path (JR.concat (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR) l_path))))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_adjustEnd_1) (cl-defgeneric jm_adjustEnd_1 (this p1)))
(cl-defmethod jm_adjustEnd_1 ((this AbPathUtilOld) l_path)
  (let ()
    (cl-block jreturn
        (if (not (jm_isValidEnd_1 this l_path))
            (progn
            (setf l_path (JR.concat l_path (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR)))))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_adjust_1) (cl-defgeneric jm_adjust_1 (this p1)))
(cl-defmethod jm_adjust_1 ((this AbPathUtilOld) l_path)
  (let ()
    (cl-block jreturn
        (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_path)
            (progn
            (cl-return-from jreturn (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR))))
        (if (>= (JR.indexOf l_path (JR.unescape "\\\\")) 0)
            (progn
            (setf l_path (JR.replace l_path 92 (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATORCHAR)))))
        (cl-return-from jreturn l_path))))

    
(unless (fboundp 'jm_getNameFromPath_1) (cl-defgeneric jm_getNameFromPath_1 (this p1)))
(cl-defmethod jm_getNameFromPath_1 ((this AbPathUtilOld) l_categoryPath)
  (let (l_endIndex l_categoryName)
    (cl-block jreturn
        (setf l_endIndex (JR.lastIndexOf l_categoryPath (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR)))
        (if (< l_endIndex 0)
            (progn
            (setf l_endIndex (JR.lastIndexOf l_categoryPath (slot-value (JR.lexicalField this 'f_filePathData) 'f_SEPARATORCHAR)))))
        (if (< l_endIndex 0)
            (progn
            (cl-return-from jreturn l_categoryPath)))
        (if (= (length l_categoryPath) (JR.i32 (+ l_endIndex 1)))
            (progn
            (setf l_categoryName (JR.substring l_categoryPath 0 l_endIndex))
            (cl-return-from jreturn (jm_getNameFromPath_1 this l_categoryName)))
            (progn
            (setf l_categoryName (JR.substring l_categoryPath (JR.i32 (+ l_endIndex 1))))
            (cl-return-from jreturn l_categoryName))))))

    
(unless (fboundp 'jm_removeNameFromPath_1) (cl-defgeneric jm_removeNameFromPath_1 (this p1)))
(cl-defmethod jm_removeNameFromPath_1 ((this AbPathUtilOld) l_categoryPath)
  (let (l_endIndex l_categoryName)
    (cl-block jreturn
        (setf l_endIndex (JR.lastIndexOf l_categoryPath (slot-value (JR.lexicalField this 'f_abPathData) 'f_SEPARATOR)))
        (if (< l_endIndex 0)
            (progn
            (setf l_endIndex (JR.lastIndexOf l_categoryPath (slot-value (JR.lexicalField this 'f_filePathData) 'f_SEPARATORCHAR)))))
        (if (< l_endIndex 0)
            (progn
            (cl-return-from jreturn (AbPath.jm_createAbPath_0))))
        (if (= (length l_categoryPath) (JR.i32 (+ l_endIndex 1)))
            (progn
            (cl-return-from jreturn (jm_removeNameFromPath_1 this (JR.substring l_categoryPath 0 (JR.i32 (- l_endIndex 1))))))
            (progn
            (setf l_categoryName (JR.substring l_categoryPath 0 l_endIndex))
            (cl-return-from jreturn (AbPath.jnew_2 l_categoryName (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))))))))


(JR.classPackage "AbPathUtilOld" "org.allbinary.logic.io.file.path")

