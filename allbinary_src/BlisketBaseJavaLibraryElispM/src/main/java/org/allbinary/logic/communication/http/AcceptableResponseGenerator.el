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
;;;; package org.allbinary.logic.communication.http

(defclass AcceptableResponseGenerator (JObject)
  ((f_logUtil :initform nil)))

(defvar AcceptableResponseGenerator.jcell_instance :jnone)
(defun AcceptableResponseGenerator.jstatic_instance ()
  (when (eq AcceptableResponseGenerator.jcell_instance :jnone) (setq AcceptableResponseGenerator.jcell_instance nil) (setq AcceptableResponseGenerator.jcell_instance (AcceptableResponseGenerator.jnew_0)))
  AcceptableResponseGenerator.jcell_instance)
(defun AcceptableResponseGenerator.jset_instance (value) (setq AcceptableResponseGenerator.jcell_instance value))
(gv-define-simple-setter AcceptableResponseGenerator.jstatic_instance AcceptableResponseGenerator.jset_instance)

    
(defun AcceptableResponseGenerator.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AcceptableResponseGenerator.jstatic_instance)))))

    
(defun AcceptableResponseGenerator.jnew_0 ()
  (let ((this (make-instance 'AcceptableResponseGenerator)))
    (AcceptableResponseGenerator.jinit_0 this)
    this))

(defun AcceptableResponseGenerator.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AcceptableResponseGenerator) l_httpServletRequest)
  (let (l_commonStrings l_acceptableResponseUtil l_acceptable l_result l_size l_index)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_acceptableResponseUtil (AcceptableResponseUtil.jm_getInstance_0))
            (setf l_acceptable (jm_getHeader_1 l_httpServletRequest "accept"))
            (setf l_result (jm_getTagName_1 l_acceptableResponseUtil 0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTP))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Request Type: " l_acceptable) this (slot-value l_commonStrings 'f_GET))))
            (if (not (null l_acceptable))
                (progn
                (setf l_size (jm_size_0 l_acceptableResponseUtil))
                (progn
                    (setf l_index 0)
                    (cl-block jbreak (while (< l_index l_size)
                        (cl-block jcontinue
                    (if (= (JR.compareTo l_acceptable (jm_get_1 l_acceptableResponseUtil l_index)) 0)
                        (progn
                        (setf l_result (jm_getTagName_1 l_acceptableResponseUtil l_index)))))
                        (setf l_index (JR.i32 (+ l_index 1))))))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTP))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Response Type: " l_result) this (slot-value l_commonStrings 'f_GET))))
            (cl-return-from jreturn l_result)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AcceptableResponseGenerator" "org.allbinary.logic.communication.http")

