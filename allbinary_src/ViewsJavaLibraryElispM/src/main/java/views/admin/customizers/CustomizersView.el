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
;;;; package views.admin.customizers

(defclass CustomizersView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_customizersVector :initform nil)))

(JR.registerInterfaces (quote CustomizersView) (quote (DomNodeInterface )))

    
(defun CustomizersView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'CustomizersView)))
    (CustomizersView.jinit_1 this l_transformInfoInterface)
    this))

(defun CustomizersView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_customizersVector) (jm_getNames_1 (TransformInfoEntityBuilder.jm_getInstance_0) (jm_getStoreName_0 (jm_getWeblisketSession_0 this))))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this CustomizersView) l_document)
  (let (l_node l_unsortedCustomizerViewVector l_size l_viewName l_index l_objectArray l_viewNameNode)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_node (jm_createElement_1 l_document (TransformTemplateCustomizersData.jstatic_NAME)))
            (setf l_unsortedCustomizerViewVector (BasicArrayListD.jnew_0))
            (setf l_size (jm_size_0 (JR.lexicalField this 'f_customizersVector)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index l_size)
                    (cl-block jcontinue
                (setf l_viewName (jm_get_1 (JR.lexicalField this 'f_customizersVector) l_index))
                (if (and (and (and (> (JR.indexOf l_viewName (CustomizerTransformInfoData.jstatic_NAME)) 0) (> (JR.indexOf l_viewName (GLOBALS2.jstatic_EDIT)) 0)) (> (JR.indexOf l_viewName (slot-value (BodyData.jm_getInstance_0) 'f_VIEWNAMEKEY)) 0)) (> (JR.indexOf l_viewName (slot-value (TitleData.jm_getInstance_0) 'f_VIEWNAMEKEY)) 0))
                    (progn
                    (jm_add_1 l_unsortedCustomizerViewVector l_viewName))))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (setf l_objectArray (jm_toArray_0 l_unsortedCustomizerViewVector))
            (Arrays.jm_sort_2 l_objectArray (StringComparator.jnew_0))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_objectArray))
                    (cl-block jcontinue
                (setf l_viewName (aref l_objectArray l_index))
                (setf l_viewNameNode (ModDomHelper.jm_createNameValueNodes_4 l_document (TransformTemplateCustomizerData.jstatic_NAME) l_viewName (jm_getPageNameHack_2 (TransformTemplateCustomizerUtil.jm_getInstance_0) l_viewName (jm_getStoreName_0 (jm_getWeblisketSession_0 this)))))
                (jm_appendChild_1 l_node l_viewNameNode))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (cl-return-from jreturn l_node)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this CustomizersView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this CustomizersView))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_addDomNodeInterfaces_0 this)
            (cl-return-from jreturn (JR.superCall (quote HttpStoreComponentView) (function jm_view_0) this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "view()" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CustomizersView" "HttpStoreComponentView")
(JR.inheritStatics "CustomizersView" "DomNodeInterface")


(JR.classPackage "CustomizersView" "views.admin.customizers")

