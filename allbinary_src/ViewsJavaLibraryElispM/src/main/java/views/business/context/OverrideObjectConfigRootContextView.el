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
;;;; package views.business.context

(defclass OverrideObjectConfigRootContextView (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

    
(defun OverrideObjectConfigRootContextView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'OverrideObjectConfigRootContextView)))
    (OverrideObjectConfigRootContextView.jinit_1 this l_transformInfoInterface)
    this))

(defun OverrideObjectConfigRootContextView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "OverrideObjectRootContextView()")))))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this OverrideObjectConfigRootContextView))
  (let (l_rootTransformInfoInterface l_stringBuffer l_nameStart l_overrideObjectConfigDocument l_transformFactory l_rootComponentInterface l_transformTemplateInterface l_componentInterface l_transformInfoObjectConfigInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 (jm_getTransformInfoInterface_0 this))) this "view()")))
            (setf l_rootTransformInfoInterface (TransformInfoHttp.jnew_1 (jm_getTransformInfoInterface_0 this)))
            (setf l_stringBuffer (StringMaker.jnew_0))
            (jm_append_1 l_stringBuffer (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)))
            (jm_append_1 l_stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (setf l_nameStart (jm_toString_0 l_stringBuffer))
            (if (> (jm_indexOf_1 (jm_getName_0 (jm_getTransformInfoInterface_0 this)) (GeneratorTransformInfoData.jstatic_NAME)) 0)
                (progn
                (jm_setName_1 l_rootTransformInfoInterface (JR.concat l_nameStart (GeneratorTransformInfoData.jstatic_NAME))))
                (if (> (jm_indexOf_1 (jm_getName_0 (jm_getTransformInfoInterface_0 this)) (RootTransformInfoData.jstatic_NAME)) 0)
                (progn
                (jm_setName_1 l_rootTransformInfoInterface (JR.concat l_nameStart (RootTransformInfoData.jstatic_NAME))))
                (progn
                (JR.throw (JR.newException "Exception" "Override Currently Not Supported")))))
            (setf l_overrideObjectConfigDocument (jm_toXmlDoc_0 (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 this))))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Retrieved OverrideObjectConfig: " (XmlDocumentHelper.jm_toString_1 l_overrideObjectConfigDocument)) this "view()")))
            (setf l_transformFactory (TransformFactory.jm_getInstance_0))
            (setf l_rootComponentInterface (jm_getInstance_3 l_transformFactory (JR.lexicalField this 'f_abeClientInformation) (jm_getName_0 l_rootTransformInfoInterface) l_rootTransformInfoInterface))
            (setf l_transformTemplateInterface l_rootComponentInterface)
            (setf l_componentInterface (jm_getInstance_3 l_transformFactory (JR.lexicalField this 'f_abeClientInformation) (jm_getName_0 l_transformTemplateInterface) (jm_getTransformInfoInterface_0 l_rootComponentInterface)))
            (setf l_transformInfoObjectConfigInterface (jm_getInstance_3 (TransformInfoObjectConfigAndManipulatorFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) (jm_getTransformInfoInterface_0 l_componentInterface) l_overrideObjectConfigDocument))
            (jm_setObjectConfigInterface_1 (jm_getTransformInfoInterface_0 l_componentInterface) l_transformInfoObjectConfigInterface)
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Set OverrideObjectConfig: " (JR.toString (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 l_componentInterface)))) this "view()")))
            (cl-return-from jreturn (jm_view_0 l_componentInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "OverrideObjectConfigRootContextView" "HttpStoreComponentView")


(JR.classPackage "OverrideObjectConfigRootContextView" "views.business.context")

