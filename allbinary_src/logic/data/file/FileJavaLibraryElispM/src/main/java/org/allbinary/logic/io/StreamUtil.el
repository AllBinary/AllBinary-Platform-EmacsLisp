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

(defclass StreamUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar StreamUtil.jcell_instance :jnone)
(defun StreamUtil.jstatic_instance ()
  (when (eq StreamUtil.jcell_instance :jnone) (setq StreamUtil.jcell_instance nil) (setq StreamUtil.jcell_instance (StreamUtil.jnew_0)))
  StreamUtil.jcell_instance)
(defun StreamUtil.jset_instance (value) (setq StreamUtil.jcell_instance value))
(gv-define-simple-setter StreamUtil.jstatic_instance StreamUtil.jset_instance)

    
(defun StreamUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (StreamUtil.jstatic_instance)))))

    
(defun StreamUtil.jnew_0 ()
  (let ((this (make-instance 'StreamUtil)))
    (StreamUtil.jinit_0 this)
    this))

(defun StreamUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_3) (cl-defgeneric jm_get_3 (this p1 p2 p3)))
(cl-defmethod jm_get_3 ((this StreamUtil) l_inputStream l_outputStream l_buffer)
  (let (l_len)
    (cl-block jreturn
        (setf l_len 0)
        (cl-block jbreak (while t
                (cl-block jcontinue
            (setf l_len (jm_read_3 l_inputStream l_buffer 0 (length l_buffer)))
            (if (/= l_len (JR.i32 (- 1)))
                (progn
                nil)
                (progn
                (cl-return-from jbreak)))
            (jm_write_3 l_outputStream l_buffer 0 l_len))))
        (cl-return-from jreturn l_outputStream))))

    
(unless (fboundp 'jm_getByteArray_3) (cl-defgeneric jm_getByteArray_3 (this p1 p2 p3)))
(cl-defmethod jm_getByteArray_3 ((this StreamUtil) l_inputStream l_outputStream2 l_byteArray)
  (let (l_outputStream)
    (cl-block jreturn
        (setf l_outputStream l_outputStream2)
        (unwind-protect (condition-case jcaught (progn
            (jm_get_3 this l_inputStream l_outputStream l_byteArray)
            (cl-return-from jreturn (jm_toByteArray_0 l_outputStream))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (jm_close_1 this l_outputStream))))))

    
(unless (fboundp 'jm_close_1) (cl-defgeneric jm_close_1 (this p1)))
(cl-defmethod jm_close_1 ((this StreamUtil) l_closeable)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null l_closeable))
                (progn
                (jm_close_0 l_closeable)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_CLOSE) l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "StreamUtil" "org.allbinary.logic.io")

