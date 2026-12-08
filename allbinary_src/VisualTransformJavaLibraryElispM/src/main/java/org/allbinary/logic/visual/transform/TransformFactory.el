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
;;;; package org.allbinary.logic.visual.transform

(defclass TransformFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar TransformFactory.jcell_instance :jnone)
(defun TransformFactory.jstatic_instance ()
  (when (eq TransformFactory.jcell_instance :jnone) (setq TransformFactory.jcell_instance nil) (setq TransformFactory.jcell_instance (TransformFactory.jnew_0)))
  TransformFactory.jcell_instance)
(defun TransformFactory.jset_instance (value) (setq TransformFactory.jcell_instance value))
(gv-define-simple-setter TransformFactory.jstatic_instance TransformFactory.jset_instance)

    
(defun TransformFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (TransformFactory.jstatic_instance)))))

    
(defun TransformFactory.jnew_0 ()
  (let ((this (make-instance 'TransformFactory)))
    (TransformFactory.jinit_0 this)
    this))

(defun TransformFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(JR.defmethod jm_getInstance_3 ((this TransformFactory) l_abeClientInformation l_viewName l_ownerTransformInfoInterface)
  (JR.overload (list
    (list (lambda ( l_abeClientInformation l_viewName l_ownerTransformInfoInterface) 
  (let (l_ownerTransformInfoHttpInterface l_transformInfoEntity l_transformInfoInterface l_anyType)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Creating Transform: " l_viewName) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (setf l_ownerTransformInfoHttpInterface l_ownerTransformInfoInterface)
            (setf l_transformInfoEntity (TransformInfoEntityBuilder.jm_getInstance_0))
            (setf l_transformInfoInterface (jm_get_3 l_transformInfoEntity l_viewName (jm_getPropertiesHashMap_0 l_ownerTransformInfoHttpInterface) (jm_getPageContext_0 l_ownerTransformInfoHttpInterface)))
            (if (null l_transformInfoInterface)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "No Such View In DB: " l_viewName)))))
            (jm_setChild_0 l_transformInfoInterface)
            (setf l_anyType (jm_getInstance_2 (TransformInfoObjectFactory.jm_getInstance_0) l_abeClientInformation l_transformInfoInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Created Transform: " l_viewName) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbeClientInformationInterface" "S" "L:TransformInfoInterface"))
    (list (lambda ( l_abeClientInformation l_propertiesHashMap l_pageContext) 
  (let (l_transformInfoData l_transformInfoEntity l_transformInfoInterface l_anyType l_stringBuffer)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_transformInfoData (TransformInfoData.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Creating Transform: " (JR.str (jm_get_1 l_propertiesHashMap (slot-value l_transformInfoData 'f_NAME)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (setf l_transformInfoEntity (TransformInfoEntityBuilder.jm_getInstance_0))
            (setf l_transformInfoInterface (jm_get_3 l_transformInfoEntity (jm_get_1 l_propertiesHashMap (slot-value l_transformInfoData 'f_NAME)) l_propertiesHashMap l_pageContext))
            (if (not (null l_transformInfoInterface))
                (progn
                (jm_override_1 l_transformInfoInterface l_propertiesHashMap))
                (progn
                (setf l_transformInfoInterface (TransformInfoHttpFactory.jm_getInstance_2 l_propertiesHashMap l_pageContext))))
            (setf l_anyType (jm_getInstance_2 (TransformInfoObjectFactory.jm_getInstance_0) l_abeClientInformation l_transformInfoInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Created Transform: " (JR.str (jm_get_1 l_propertiesHashMap (slot-value l_transformInfoData 'f_NAME)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE))))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer "Failed To Get Instance: ")
                (jm_append_1 l_stringBuffer (jm_get_1 l_propertiesHashMap (slot-value (TransformInfoData.jm_getInstance_0) 'f_NAME)))
                (jm_append_1 l_stringBuffer "->TransformFactory")
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:AbeClientInformationInterface" "L:HashMap" "L:PageContext"))) l_abeClientInformation l_viewName l_ownerTransformInfoInterface))

    
    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this TransformFactory) l_abeClientInformation l_transformInfoInterface)
  (let (l_anyType)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Creating Transform: " (jm_getName_0 l_transformInfoInterface)) this "getInstance(TransformInfoInterface)")))
            (setf l_anyType (jm_getInstance_2 (TransformInfoObjectFactory.jm_getInstance_0) l_abeClientInformation l_transformInfoInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORY))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Created Transform: " (jm_getName_0 l_transformInfoInterface)) this "getInstance(TransformInfoInterface)")))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getInstance(TransformInfoInterface)" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransformFactory" "org.allbinary.logic.visual.transform")

