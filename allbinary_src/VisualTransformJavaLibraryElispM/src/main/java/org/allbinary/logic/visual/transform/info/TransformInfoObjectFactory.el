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
;;;; package org.allbinary.logic.visual.transform.info

(defclass TransformInfoObjectFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar TransformInfoObjectFactory.jcell_instance :jnone)
(defun TransformInfoObjectFactory.jstatic_instance ()
  (when (eq TransformInfoObjectFactory.jcell_instance :jnone) (setq TransformInfoObjectFactory.jcell_instance nil) (setq TransformInfoObjectFactory.jcell_instance (TransformInfoObjectFactory.jnew_0)))
  TransformInfoObjectFactory.jcell_instance)
(defun TransformInfoObjectFactory.jset_instance (value) (setq TransformInfoObjectFactory.jcell_instance value))
(gv-define-simple-setter TransformInfoObjectFactory.jstatic_instance TransformInfoObjectFactory.jset_instance)

    
(defun TransformInfoObjectFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformInfoObjectFactory.jstatic_instance)))))

    
(defun TransformInfoObjectFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoObjectFactory)))
    (TransformInfoObjectFactory.jinit_0 this)
    this))

(defun TransformInfoObjectFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformInfoObjectFactory) l_abeClientInformation l_transformInfoInterface)
  (let (l_commonStrings l_params l_classes l_anyType l_stringBuffer l_error)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Creating View: " (jm_getName_0 l_transformInfoInterface)) this (slot-value l_commonStrings 'f_GET_INSTANCE))))
            (setf l_params (JR.newArray nil 1))
            (setf l_classes (JR.newArray nil 1))
            (setf (aref l_classes 0) "TransformInfoInterface")
            (setf (aref l_params 0) l_transformInfoInterface)
            (setf l_anyType (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation (jm_getObjectFile_0 l_transformInfoInterface) l_classes l_params))
            (if (null l_anyType)
                (progn
                (if (not (null l_transformInfoInterface))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nNo Such View Name: "))
                    (jm_append_1 l_stringBuffer (jm_getName_0 l_transformInfoInterface))
                    (jm_append_1 l_stringBuffer (JR.unescape "\\nNo Such View Object: "))
                    (jm_append_1 l_stringBuffer (jm_getObjectFile_0 l_transformInfoInterface))
                    (JR.throw (JR.newException "Exception" (jm_toString_0 l_stringBuffer))))
                    (progn
                    (JR.throw (JR.newException "Exception" "No Such View Object since transformInfo is null"))))))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Get Instance: ")
            (if (not (null l_transformInfoInterface))
                (progn
                (setf l_error (JR.concat l_error (jm_getName_0 l_transformInfoInterface)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) l_error this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Get Instance: ")
            (if (not (null l_transformInfoInterface))
                (progn
                (setf l_error (JR.concat l_error (jm_getName_0 l_transformInfoInterface)))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) l_error this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransformInfoObjectFactory" "org.allbinary.logic.visual.transform.info")

