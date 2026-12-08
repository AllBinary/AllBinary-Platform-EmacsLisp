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
;;;; package views.generic.advertisement.area

(defclass AdvertisementAreaView (HttpStoreComponentView)
  ((f_logUtil :initform nil)
   (f_advertisementAreaName :initform nil)))

(JR.registerInterfaces (quote AdvertisementAreaView) (quote (DomNodeInterface )))

    
(defun AdvertisementAreaView.jnew_1 (l_transformInfoInterface)
  (let ((this (make-instance 'AdvertisementAreaView)))
    (AdvertisementAreaView.jinit_1 this l_transformInfoInterface)
    this))

(defun AdvertisementAreaView.jinit_1 (this l_transformInfoInterface)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "HttpStoreComponentView" 1 this l_transformInfoInterface)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
     nil)
        (setf (JR.lexicalField this 'f_advertisementAreaName) (jm_get_1 (jm_getPropertiesHashMap_0 this) (slot-value (AdvertisementAreaData.jm_getInstance_0) 'f_NAME)))))
  this)

    
(unless (fboundp 'jm_toXmlNode_1) (cl-defgeneric jm_toXmlNode_1 (this p1)))
(cl-defmethod jm_toXmlNode_1 ((this AdvertisementAreaView) l_document)
  (let (l_advertisementAreasEntityInterface l_advertisementAreaInterface)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_advertisementAreasEntityInterface (AdvertisementAreasEntityFactory.jm_getInstance_0))
            (setf l_advertisementAreaInterface (jm_get_2 l_advertisementAreasEntityInterface (jm_getStoreName_0 (jm_getTransformInfoInterface_0 this)) (JR.lexicalField this 'f_advertisementAreaName)))
            (cl-return-from jreturn nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_XSLLOGGINGERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_FAILURE) this "toXmlNode" l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_addDomNodeInterfaces_0) (cl-defgeneric jm_addDomNodeInterfaces_0 (this)))
(cl-defmethod jm_addDomNodeInterfaces_0 ((this AdvertisementAreaView))
  (let ()
    (cl-block jreturn
        (jm_addDomNodeInterface_1 this this))))

    
(unless (fboundp 'jm_view_0) (cl-defgeneric jm_view_0 (this)))
(cl-defmethod jm_view_0 ((this AdvertisementAreaView))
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
(JR.inheritStatics "AdvertisementAreaView" "HttpStoreComponentView")
(JR.inheritStatics "AdvertisementAreaView" "DomNodeInterface")


(JR.classPackage "AdvertisementAreaView" "views.generic.advertisement.area")

