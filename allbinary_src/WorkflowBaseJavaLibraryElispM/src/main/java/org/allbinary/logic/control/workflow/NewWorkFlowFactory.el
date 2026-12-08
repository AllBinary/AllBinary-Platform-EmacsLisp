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

(defclass NewWorkFlowFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar NewWorkFlowFactory.jcell_instance :jnone)
(defun NewWorkFlowFactory.jstatic_instance ()
  (when (eq NewWorkFlowFactory.jcell_instance :jnone) (setq NewWorkFlowFactory.jcell_instance nil) (setq NewWorkFlowFactory.jcell_instance (NewWorkFlowFactory.jnew_0)))
  NewWorkFlowFactory.jcell_instance)
(defun NewWorkFlowFactory.jset_instance (value) (setq NewWorkFlowFactory.jcell_instance value))
(gv-define-simple-setter NewWorkFlowFactory.jstatic_instance NewWorkFlowFactory.jset_instance)

    
(defun NewWorkFlowFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (NewWorkFlowFactory.jstatic_instance)))))

    
(defun NewWorkFlowFactory.jnew_0 ()
  (let ((this (make-instance 'NewWorkFlowFactory)))
    (NewWorkFlowFactory.jinit_0 this)
    this))

(defun NewWorkFlowFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_3) (cl-defgeneric jm_getInstance_3 (this p1 p2 p3)))
(cl-defmethod jm_getInstance_3 ((this NewWorkFlowFactory) l_abeClientInformation l_hashMap l_pageContext)
  (let (l_className l_params l_classes l_anyType l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_className (jm_get_1 l_hashMap (DynamicObjectData.jstatic_NAME)))
            (setf l_params (JR.newArray nil 2))
            (setf l_classes (JR.newArray nil 2))
            (setf (aref l_classes 0) (JR.className l_hashMap))
            (setf (aref l_classes 1) (jm_getClass_2 (AbeFactory.jm_getInstance_0) l_abeClientInformation "javax.servlet.jsp.PageContext"))
            (setf (aref l_params 0) l_hashMap)
            (setf (aref l_params 1) l_pageContext)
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

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this NewWorkFlowFactory) l_abeClientInformation l_className)
  (let (l_stringUtil l_anyType l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_stringUtil (StringUtil.jm_getInstance_0))
            (if (and (not (null l_className)) (/= (JR.compareTo l_className (slot-value l_stringUtil 'f_EMPTY_STRING)) 0))
                (progn
                (setf l_anyType (jm_getInstance_4 (AbeFactory.jm_getInstance_0) l_abeClientInformation l_className nil nil))
                (cl-return-from jreturn (WorkFlowWrapper.jnew_1 l_anyType)))
                (progn
                (JR.throw (JR.newException "Exception" "No WorkFlow ClassName"))))) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "NewWorkFlowFactory" "org.allbinary.logic.control.workflow")

