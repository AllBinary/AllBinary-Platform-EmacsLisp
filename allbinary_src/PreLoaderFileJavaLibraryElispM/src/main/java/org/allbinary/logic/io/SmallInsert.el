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

(defclass SmallInsert (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_fileName :initform nil)
   (f_string :initform nil)))

    
(defun SmallInsert.jnew_1 (l_fileName)
  (let ((this (make-instance 'SmallInsert)))
    (SmallInsert.jinit_1 this l_fileName)
    this))

(defun SmallInsert.jinit_1 (this l_fileName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileName) l_fileName)
        (setf (JR.lexicalField this 'f_string) (jm_readAsString_1 (AbFileSystem.jm_getInstance_0) l_fileName))))
  this)

    
(unless (fboundp 'jm_atBeginning_1) (cl-defgeneric jm_atBeginning_1 (this p1)))
(cl-defmethod jm_atBeginning_1 ((this SmallInsert) l_text)
  (let (l_idFile l_idOutData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_idFile (FileOutputStream.jnew_1 (JR.lexicalField this 'f_fileName)))
            (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
            (jm_writeBytes_1 l_idOutData (JR.concat l_text (JR.lexicalField this 'f_string)))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insertAtBeginning" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_after_2) (cl-defgeneric jm_after_2 (this p1 p2)))
(cl-defmethod jm_after_2 ((this SmallInsert) l_text l_after)
  (let (l_index l_start l_end l_idFile l_idOutData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_index (JR.indexOf (JR.lexicalField this 'f_string) l_after))
            (if (< l_index 0)
                (progn
                (JR.println (JR.concat (JR.concat (JR.concat "No such start: " l_after) " in: ") (JR.lexicalField this 'f_string)))
                (cl-return-from jreturn nil)))
            (setf l_index (JR.i32 (+ l_index (length l_after))))
            (setf l_start (JR.substring (JR.lexicalField this 'f_string) 0 l_index))
            (setf l_end (JR.substring (JR.lexicalField this 'f_string) (JR.i32 (+ l_index 1)) (length (JR.lexicalField this 'f_string))))
            (setf l_idFile (FileOutputStream.jnew_1 (JR.lexicalField this 'f_fileName)))
            (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
            (jm_writeBytes_1 l_idOutData (JR.concat (JR.concat l_start l_text) l_end))
            (jm_close_0 l_idOutData)
            (jm_close_0 l_idFile)
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "after" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_atEnd_1) (cl-defgeneric jm_atEnd_1 (this p1)))
(cl-defmethod jm_atEnd_1 ((this SmallInsert) l_text)
  (let (l_idFile l_idOutData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_idFile (FileOutputStream.jnew_1 (JR.lexicalField this 'f_fileName)))
            (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
            (jm_writeBytes_1 l_idOutData (JR.concat (JR.lexicalField this 'f_string) l_text))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "insertAtEnd" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "SmallInsert" "org.allbinary.logic.io")

