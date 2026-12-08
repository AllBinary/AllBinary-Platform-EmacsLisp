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

(defclass LineReader (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_fileName :initform nil)
   (f_string :initform nil)
   (f_index :initform 0)
   (f_idFile :initform nil)
   (f_idData :initform nil)))

    
(defun LineReader.jnew_1 (l_fileName)
  (let ((this (make-instance 'LineReader)))
    (LineReader.jinit_1 this l_fileName)
    this))

(defun LineReader.jinit_1 (this l_fileName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    (setf (slot-value this 'f_index) 0)
    
    
  (let (l_bytes)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_bytes (JR.tagArray "B" (JR.newArray 0 100000)))
            (setf (JR.lexicalField this 'f_fileName) l_fileName)
            (setf (JR.lexicalField this 'f_idFile) (AbFileInputStream.jnew_1 l_fileName))
            (jm_read_1 (JR.lexicalField this 'f_idFile) l_bytes)
            (setf (JR.lexicalField this 'f_string) (JR.newString l_bytes))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "File: " l_fileName) this "LineReader" l_e)
            (progn
                nil))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_hasNext_0) (cl-defgeneric jm_hasNext_0 (this)))
(cl-defmethod jm_hasNext_0 ((this LineReader))
  (let (l_nextIndex)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_nextIndex (JR.indexOf (JR.lexicalField this 'f_string) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE) (JR.lexicalField this 'f_index)))
            (if (= l_nextIndex (JR.i32 (- 1)))
                (progn
                (cl-return-from jreturn nil)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "hasNext" l_e)
            (progn
                nil)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_next_0) (cl-defgeneric jm_next_0 (this)))
(cl-defmethod jm_next_0 ((this LineReader))
  (let (l_nextIndex l_temp)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_nextIndex (JR.indexOf (JR.lexicalField this 'f_string) (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE) (JR.lexicalField this 'f_index)))
            (if (= l_nextIndex (JR.i32 (- 1)))
                (progn
                (JR.throw (JR.newException "Exception" "next() should have been called first"))))
            (setf l_temp (JR.substring (JR.lexicalField this 'f_string) (JR.lexicalField this 'f_index) l_nextIndex))
            (setf (JR.lexicalField this 'f_index) (JR.i32 (+ l_nextIndex 1)))
            (cl-return-from jreturn l_temp)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "next" l_e)
            (progn
                nil)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LineReader" "org.allbinary.logic.io")

