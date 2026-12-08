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
;;;; package org.allbinary.logic.system.security.licensing

(defclass PartnerIdentifierFileUtil (JObject)
  ((f_logUtil :initform nil)
   (f_FILE_NAME :initform nil)))

(defvar PartnerIdentifierFileUtil.jcell_instance :jnone)
(defun PartnerIdentifierFileUtil.jstatic_instance ()
  (when (eq PartnerIdentifierFileUtil.jcell_instance :jnone) (setq PartnerIdentifierFileUtil.jcell_instance nil) (setq PartnerIdentifierFileUtil.jcell_instance (PartnerIdentifierFileUtil.jnew_0)))
  PartnerIdentifierFileUtil.jcell_instance)
(defun PartnerIdentifierFileUtil.jset_instance (value) (setq PartnerIdentifierFileUtil.jcell_instance value))
(gv-define-simple-setter PartnerIdentifierFileUtil.jstatic_instance PartnerIdentifierFileUtil.jset_instance)

(defun PartnerIdentifierFileUtil.jnew_0 ()
  (let ((this (make-instance 'PartnerIdentifierFileUtil)))
    (PartnerIdentifierFileUtil.jinit_0 this)
    this))

(defun PartnerIdentifierFileUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_FILE_NAME) "partner.txt")
  this)

    
(defun PartnerIdentifierFileUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PartnerIdentifierFileUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_get_0) (cl-defgeneric jm_get_0 (this)))
(cl-defmethod jm_get_0 ((this PartnerIdentifierFileUtil))
  (let (l_resourceUtil l_inputStream l_inputStreamReader l_chars l_size l_partnerString l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_resourceUtil (ResourceUtil.jm_getInstance_0))
            (setf l_inputStream (jm_getResourceAsStream_1 l_resourceUtil (JR.lexicalField this 'f_FILE_NAME)))
            (setf l_inputStreamReader (InputStreamReader.jnew_1 l_inputStream))
            (setf l_chars (JR.tagArray "C" (JR.newArray 0 30)))
            (setf l_size (jm_read_1 l_inputStreamReader l_chars))
            (setf l_partnerString (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
            (if (> l_size 0)
                (progn
                (setf l_partnerString (JR.fromChars l_chars 0 l_size))))
            (jm_close_0 l_inputStreamReader)
            (cl-return-from jreturn l_partnerString)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET) l_e)
            (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "PartnerIdentifierFileUtil" "org.allbinary.logic.system.security.licensing")

