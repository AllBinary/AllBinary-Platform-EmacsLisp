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
;;;; package views.compound

(defclass CompoundTransform (AbTransformer)
  ((f_logUtil :initform nil)
   (f_abeClientInformation :initform nil)))

    
(defun CompoundTransform.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'CompoundTransform)))
    (CompoundTransform.jinit_1 this l_transformInfoInterface)
    this))

(defun CompoundTransform.jinit_1 (this l_transformInfoInterface)
  (let (l_objectConfig l_templateInputStream)
    (cl-block jreturn
        (progn (JR.superInit "AbTransformer" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_abeClientInformation) (ServiceClientInformationInterfaceFactory.jm_getInstance_0)) nil)
        (jm_setURIResolver_1 this (StoreUriResolver.jnew_2 (jm_getTransformInfoInterface_0 this) (jm_getURIResolver_0 this)))
        (setf l_objectConfig (CompoundContextTransformInfoObjectConfig.jnew_3 (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 this) (jm_toXmlDoc_0 (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 this)))))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.unescape "\\nObjectConfig: \\n") (jm_toString_0 l_objectConfig)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
        (setf l_templateInputStream (jm_createInputStream_0 l_objectConfig))
        (jm_setInputStream_1 this l_templateInputStream)))
  this)
(JR.inheritStatics "CompoundTransform" "AbTransformer")


(JR.classPackage "CompoundTransform" "views.compound")

