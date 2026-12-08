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
;;;; package org.allbinary.logic.control.workflow

(defclass DbWorkFlowFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar DbWorkFlowFactory.jcell_instance :jnone)
(defun DbWorkFlowFactory.jstatic_instance ()
  (when (eq DbWorkFlowFactory.jcell_instance :jnone) (setq DbWorkFlowFactory.jcell_instance nil) (setq DbWorkFlowFactory.jcell_instance (DbWorkFlowFactory.jnew_0)))
  DbWorkFlowFactory.jcell_instance)
(defun DbWorkFlowFactory.jset_instance (value) (setq DbWorkFlowFactory.jcell_instance value))
(gv-define-simple-setter DbWorkFlowFactory.jstatic_instance DbWorkFlowFactory.jset_instance)

    
(defun DbWorkFlowFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (DbWorkFlowFactory.jstatic_instance)))))

    
(defun DbWorkFlowFactory.jnew_0 ()
  (let ((this (make-instance 'DbWorkFlowFactory)))
    (DbWorkFlowFactory.jinit_0 this)
    this))

(defun DbWorkFlowFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this DbWorkFlowFactory) l_abeClientInformation l_hashMap)
  (let (l_className l_params l_classes l_anyType l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_className (jm_get_1 l_hashMap (DynamicObjectData.jstatic_NAME)))
            (setf l_params (JR.newArray nil 1))
            (setf l_classes (JR.newArray nil 1))
            (setf (aref l_classes 0) (JR.className l_hashMap))
            (setf (aref l_params 0) l_hashMap)
            (setf l_anyType (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation l_className l_classes l_params))
            (cl-return-from jreturn (WorkFlowWrapper.jnew_1 l_anyType))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getInstance(HashMap)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "getInstance(HashMap)" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "DbWorkFlowFactory" "org.allbinary.logic.control.workflow")

