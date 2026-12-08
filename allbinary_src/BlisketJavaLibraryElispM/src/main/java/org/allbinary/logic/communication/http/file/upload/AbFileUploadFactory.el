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
;;;; package org.allbinary.logic.communication.http.file.upload

(defclass AbFileUploadFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar AbFileUploadFactory.jcell_instance :jnone)
(defun AbFileUploadFactory.jstatic_instance ()
  (when (eq AbFileUploadFactory.jcell_instance :jnone) (setq AbFileUploadFactory.jcell_instance nil) (setq AbFileUploadFactory.jcell_instance (AbFileUploadFactory.jnew_0)))
  AbFileUploadFactory.jcell_instance)
(defun AbFileUploadFactory.jset_instance (value) (setq AbFileUploadFactory.jcell_instance value))
(gv-define-simple-setter AbFileUploadFactory.jstatic_instance AbFileUploadFactory.jset_instance)

    
(defun AbFileUploadFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AbFileUploadFactory.jstatic_instance)))))

    
(defun AbFileUploadFactory.jnew_0 ()
  (let ((this (make-instance 'AbFileUploadFactory)))
    (AbFileUploadFactory.jinit_0 this)
    this))

(defun AbFileUploadFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getFileItemStreamList_1) (cl-defgeneric jm_getFileItemStreamList_1 (this p1)))
(cl-defmethod jm_getFileItemStreamList_1 ((this AbFileUploadFactory) l_httpServletRequest)
  (let (l_fileUpload l_iterator l_items l_fileItemStream l_fileItem l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_fileUpload (AbFileUpload.jnew_1 (AbFileItemFactory.jnew_0)))
            (setf l_iterator (jm_getItemIterator_1 l_fileUpload l_httpServletRequest))
            (setf l_items (ArrayList.jnew_0))
            (cl-block jbreak (while (jm_hasNext_0 l_iterator)
                    (cl-block jcontinue
                (setf l_fileItemStream (jm_next_0 l_iterator))
                (HttpFileUploadUtil.jm_log_1 l_fileItemStream)
                (setf l_fileItem (AbFileItem.jnew_3 (jm_getName_0 l_fileItemStream) (jm_getFieldName_0 l_fileItemStream) (jm_getBytes_1 (FileItemUtil.jm_getInstance_0) l_fileItemStream)))
                (jm_add_1 l_items l_fileItem))))
            (cl-return-from jreturn l_items)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "get()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getFileItemList_1) (cl-defgeneric jm_getFileItemList_1 (this p1)))
(cl-defmethod jm_getFileItemList_1 ((this AbFileUploadFactory) l_httpServletRequest)
  (let (l_abFileUpload l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_abFileUpload (AbFileUpload.jnew_1 (AbFileItemFactory.jnew_0)))
            (cl-return-from jreturn (jm_parseRequest_1 l_abFileUpload l_httpServletRequest))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "get()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AbFileUploadFactory" "org.allbinary.logic.communication.http.file.upload")

