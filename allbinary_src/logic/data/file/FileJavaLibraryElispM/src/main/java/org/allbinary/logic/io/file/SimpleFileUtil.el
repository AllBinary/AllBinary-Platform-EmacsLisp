;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass SimpleFileUtil (JObject)
  ((f_logUtil :initform nil)
   (f_NULL_WRITER :initform nil)
   (f_NULL_READER :initform nil)
   (f_commonStrings :initform nil)
   (f_nullUtil :initform nil)
   (f_streamUtil :initform nil)))

(defvar SimpleFileUtil.jcell_instance :jnone)
(defun SimpleFileUtil.jstatic_instance ()
  (when (eq SimpleFileUtil.jcell_instance :jnone) (setq SimpleFileUtil.jcell_instance nil) (setq SimpleFileUtil.jcell_instance (SimpleFileUtil.jnew_0)))
  SimpleFileUtil.jcell_instance)
(defun SimpleFileUtil.jset_instance (value) (setq SimpleFileUtil.jcell_instance value))
(gv-define-simple-setter SimpleFileUtil.jstatic_instance SimpleFileUtil.jset_instance)

(defun SimpleFileUtil.jnew_0 ()
  (let ((this (make-instance 'SimpleFileUtil)))
    (SimpleFileUtil.jinit_0 this)
    this))

(defun SimpleFileUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_NULL_WRITER) (SimpleFileUtil.jm_nullWriter_0))
    (setf (slot-value this 'f_NULL_READER) (SimpleFileUtil.jm_nullReader_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_nullUtil) (NullUtil.jm_getInstance_0))
    (setf (slot-value this 'f_streamUtil) (StreamUtil.jm_getInstance_0))
  this)

    
(defun SimpleFileUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SimpleFileUtil.jstatic_instance)))))

    
(defun SimpleFileUtil.jm_nullOutputStream_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullOutputStream.jstatic_NULL_OUTPUT_STREAM)))))

    
(defun SimpleFileUtil.jm_nullWriter_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullWriter.jstatic_NULL_WRITER)))))

    
(defun SimpleFileUtil.jm_nullReader_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NullReader.jstatic_NULL_READER)))))

    
(unless (fboundp 'jm_loadFileAsList_3) (cl-defgeneric jm_loadFileAsList_3 (this p1 p2 p3)))
(cl-defmethod jm_loadFileAsList_3 ((this SimpleFileUtil) l_inputStream l_max l_byteArray1)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_loadFileAsListReturnLine_4 this l_inputStream l_max l_byteArray1 0)))))

    
(unless (fboundp 'jm_loadFileAsListReturnLine_4) (cl-defgeneric jm_loadFileAsListReturnLine_4 (this p1 p2 p3 p4)))
(cl-defmethod jm_loadFileAsListReturnLine_4 ((this SimpleFileUtil) l_inputStream l_max l_byteArray1 l_includeReturnLine)
  (let (l_stringList l_byteArray l_outputStream2 l_size l_index l_startIndex l_returnLine l_s)
    (cl-block jreturn
        (setf l_stringList (BasicArrayListD.jnew_0))
        (if (null l_inputStream)
            (progn
            (cl-return-from jreturn l_stringList)))
        (setf l_byteArray (slot-value (JR.lexicalField this 'f_nullUtil) 'f_NULL_BYTE_ARRAY))
        (condition-case jcaught (progn
            (setf l_outputStream2 (ByteArrayOutputStream.jnew_1 l_max))
            (setf l_byteArray (jm_getByteArray_3 (JR.lexicalField this 'f_streamUtil) l_inputStream l_outputStream2 l_byteArray1))
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_inputStream)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_close_1 (JR.lexicalField this 'f_streamUtil) l_inputStream)
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_ADD) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (if (null l_byteArray)
            (progn
            (cl-return-from jreturn l_stringList)))
        (setf l_size (length l_byteArray))
        (setf l_index 0)
        (setf l_startIndex 0)
        (setf l_returnLine 0)
        (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_startIndex l_index)
            (cl-block jbreak (while (and (< l_index (JR.i32 (- l_size 1))) (/= (aref l_byteArray l_index) (JR.i8 10)))
                    (cl-block jcontinue
                (setf l_index (JR.i32 (+ l_index 1))))))
            (if (= l_includeReturnLine 0)
                (progn
                (if (and (> l_index 0) (= (aref l_byteArray (JR.i32 (- l_index 1))) (JR.i8 13)))
                    (progn
                    (setf l_returnLine 1))
                    (progn
                    (setf l_returnLine 0)))))
            (setf l_s (JR.fromChars l_byteArray l_startIndex (JR.i32 (- (JR.i32 (- (JR.i32 (+ l_index l_includeReturnLine)) l_returnLine)) l_startIndex))))
            (jm_add_1 l_stringList l_s)
            (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_stringList))))

    
(unless (fboundp 'jm_createStringFromArrayOfStrings_1) (cl-defgeneric jm_createStringFromArrayOfStrings_1 (this p1)))
(cl-defmethod jm_createStringFromArrayOfStrings_1 ((this SimpleFileUtil) l_stringArray)
  (let (l_stringMaker l_size l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_size (length l_stringArray))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 l_stringMaker (aref l_stringArray l_index)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringMaker)))))


(JR.classPackage "SimpleFileUtil" "org.allbinary.logic.io.file")

