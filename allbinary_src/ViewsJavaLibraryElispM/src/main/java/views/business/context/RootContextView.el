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

(defclass RootContextView (HttpStoreComponentView)
  ((f_logUtil :initform nil)))

(JR.registerInterfaces (quote RootContextView) (quote (TransformTemplateInterface )))

    
(defun RootContextView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'RootContextView)))
    (RootContextView.jinit_1 this l_transformInfoInterface)
    this))

(defun RootContextView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0)) nil)
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 l_transformInfoInterface)) this "RootContextView()")))))
  this)

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this RootContextView))
  (let (l_viewName l_componentInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "View Name: " (jm_getName_0 (jm_getTransformInfoInterface_0 this))) this "view()")))
            (setf l_viewName (jm_getName_0 this))
            (setf l_componentInterface (jm_getInstance_3 (TransformFactory.jm_getInstance_0) (JR.lexicalField this 'f_abeClientInformation) l_viewName (jm_getTransformInfoInterface_0 this)))
            (cl-return-from jreturn (jm_view_0 l_componentInterface))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this RootContextView))
  (let (l_objectConfig l_componentsVector l_transformInfoInterface l_viewName)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_objectConfig (NoTemplateTransformInfoObjectConfig.jnew_2 (jm_getTransformInfoInterface_0 this) (jm_toXmlDoc_0 (jm_getObjectConfigInterface_0 (jm_getTransformInfoInterface_0 this)))))
            (setf l_componentsVector (jm_getTransforms_0 l_objectConfig))
            (if (= (jm_size_0 l_componentsVector) 0)
                (progn
                (JR.throw (JR.newException "Exception" "Template View Not Set - No Components"))))
            (if (> (jm_size_0 l_componentsVector) 1)
                (progn
                (JR.throw (JR.newException "Exception" (JR.concat "To Many Root Template Views: " (JR.str (jm_size_0 l_componentsVector)))))))
            (setf l_transformInfoInterface (jm_get_1 l_componentsVector 0))
            (setf l_viewName (jm_getName_0 l_transformInfoInterface))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEW))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Root Template With View Name: " l_viewName) this "getName()")))
            (if (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_viewName)
                (progn
                (JR.throw (JR.newException "Exception" "Template View Not Set - No View Name"))))
            (cl-return-from jreturn l_viewName)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "getName()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "RootContextView" "HttpStoreComponentView")
(JR.inheritStatics "RootContextView" "TransformTemplateInterface")


(JR.classPackage "RootContextView" "views.business.context")

