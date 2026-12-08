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

(defclass CloudStreamUtil (JObject)
  ((f_logUtil :initform nil)))

(defvar CloudStreamUtil.jcell_instance :jnone)
(defun CloudStreamUtil.jstatic_instance ()
  (when (eq CloudStreamUtil.jcell_instance :jnone) (setq CloudStreamUtil.jcell_instance nil) (setq CloudStreamUtil.jcell_instance (CloudStreamUtil.jnew_0)))
  CloudStreamUtil.jcell_instance)
(defun CloudStreamUtil.jset_instance (value) (setq CloudStreamUtil.jcell_instance value))
(gv-define-simple-setter CloudStreamUtil.jstatic_instance CloudStreamUtil.jset_instance)

(defun CloudStreamUtil.jnew_0 ()
  (let ((this (make-instance 'CloudStreamUtil)))
    (CloudStreamUtil.jinit_0 this)
    this))

(defun CloudStreamUtil.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  this)

    
(defun CloudStreamUtil.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (CloudStreamUtil.jstatic_instance)))))

    
(unless (fboundp 'jm_getFile_1) (cl-defgeneric jm_getFile_1 (this p1)))
(cl-defmethod jm_getFile_1 ((this CloudStreamUtil) l_file)
  (let (l_inputStream l_available)
    (cl-block jreturn
        (setf l_inputStream (AbFileInputStream.jm_createFromAbFile_1 l_file))
        (setf l_available (jm_available_0 l_inputStream))
        (if (> l_available 0)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Cloud File Bytes: " (JR.str l_available)) this "processRequest()")))))
        (cl-return-from jreturn l_inputStream))))

    
(unless (fboundp 'jm_getFileAnyWhere_1) (cl-defgeneric jm_getFileAnyWhere_1 (this p1)))
(cl-defmethod jm_getFileAnyWhere_1 ((this CloudStreamUtil) l_file)
  (let (l_inputStream l_available)
    (cl-block jreturn
        (setf l_inputStream (AbFileLocalInputStream.jnew_1 l_file))
        (setf l_available (jm_available_0 l_inputStream))
        (if (> l_available 0)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Local File Bytes: " (JR.str l_available)) this "processRequest()"))))
            (progn
            (setf l_inputStream (AbFileInputStream.jm_createFromAbFile_1 l_file))
            (setf l_available (jm_available_0 l_inputStream))
            (if (> l_available 0)
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Cloud File Bytes: " (JR.str l_available)) this "processRequest()")))))))
        (cl-return-from jreturn l_inputStream))))

    
(unless (fboundp 'jm_getFileLocal_1) (cl-defgeneric jm_getFileLocal_1 (this p1)))
(cl-defmethod jm_getFileLocal_1 ((this CloudStreamUtil) l_file)
  (let (l_inputStream l_available)
    (cl-block jreturn
        (setf l_inputStream (AbFileLocalInputStream.jnew_1 l_file))
        (setf l_available (jm_available_0 l_inputStream))
        (if (> l_available 0)
            (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Local File Bytes: " (JR.str l_available)) this "processRequest()")))))
        (cl-return-from jreturn l_inputStream))))


(JR.classPackage "CloudStreamUtil" "org.allbinary.logic.io")

