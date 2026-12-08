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

(defclass SmallDelete (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_fileName :initform nil)
   (f_string :initform nil)))

    
(defun SmallDelete.jnew_1 (l_fileName)
  (let ((this (make-instance 'SmallDelete)))
    (SmallDelete.jinit_1 this l_fileName)
    this))

(defun SmallDelete.jinit_1 (this l_fileName)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_fileName) l_fileName)
        (setf (JR.lexicalField this 'f_string) (jm_readAsString_1 (AbFileSystem.jm_getInstance_0) l_fileName))))
  this)

    
(unless (fboundp 'jm_deleteAtStart_2) (cl-defgeneric jm_deleteAtStart_2 (this p1 p2)))
(cl-defmethod jm_deleteAtStart_2 ((this SmallDelete) l_start l_end)
  (let (l_beginIndex l_endIndex l_text l_idFile l_idOutData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_beginIndex 0)
            (setf l_endIndex 0)
            (setf l_beginIndex (JR.indexOf (JR.lexicalField this 'f_string) l_start))
            (setf l_endIndex (JR.indexOf (JR.lexicalField this 'f_string) l_end))
            (if (and (and (and (and (> l_endIndex l_beginIndex) (>= l_beginIndex 0)) (>= l_endIndex 0)) (< l_beginIndex 10)) (< l_endIndex 525))
                (progn
                (setf l_text (JR.substring (JR.lexicalField this 'f_string) l_endIndex (length (JR.lexicalField this 'f_string))))
                (setf l_idFile (FileOutputStream.jnew_1 (JR.lexicalField this 'f_fileName)))
                (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
                (jm_writeBytes_1 l_idOutData l_text)
                (cl-return-from jreturn t)))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "deleteAtStart" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_deleteBetween_3) (cl-defgeneric jm_deleteBetween_3 (this p1 p2 p3)))
(cl-defmethod jm_deleteBetween_3 ((this SmallDelete) l_start l_end l_newText)
  (let (l_beginIndex l_endIndex l_newStart l_text l_idFile l_idOutData)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_beginIndex 0)
            (setf l_endIndex 0)
            (setf l_beginIndex (JR.indexOf (JR.lexicalField this 'f_string) l_start))
            (setf l_endIndex (JR.indexOf (JR.lexicalField this 'f_string) l_end))
            (if (and (and (and (and (> l_endIndex l_beginIndex) (>= l_beginIndex 0)) (>= l_endIndex 0)) (< l_beginIndex 50)) (< l_endIndex 425))
                (progn
                (setf l_newStart (JR.substring (JR.lexicalField this 'f_string) 0 l_beginIndex))
                (setf l_text (JR.substring (JR.lexicalField this 'f_string) (JR.i32 (+ l_endIndex (length l_end))) (length (JR.lexicalField this 'f_string))))
                (setf l_idFile (FileOutputStream.jnew_1 (JR.lexicalField this 'f_fileName)))
                (setf l_idOutData (DataOutputStream.jnew_1 l_idFile))
                (jm_writeBytes_1 l_idOutData (JR.concat (JR.concat l_newStart l_newText) l_text))
                (cl-return-from jreturn t)))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_IDLOGGING))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "deleteAtStart" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "SmallDelete" "org.allbinary.logic.io")

