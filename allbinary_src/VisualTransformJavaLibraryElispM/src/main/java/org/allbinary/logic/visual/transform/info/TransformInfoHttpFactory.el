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

(defclass TransformInfoHttpFactory (JObject)
  ())

    
(defun TransformInfoHttpFactory.jnew_0 ()
  (let ((this (make-instance 'TransformInfoHttpFactory)))
    (TransformInfoHttpFactory.jinit_0 this)
    this))

(defun TransformInfoHttpFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun TransformInfoHttpFactory.jm_getInstance_2 (l_propertiesHashMap l_pageContext)
  (let (l_logUtil l_weblisketSession l_storeFrontInterface l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_weblisketSession (WeblisketSession.jnew_2 l_propertiesHashMap l_pageContext))
            (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) (jm_getStoreName_0 l_weblisketSession)))
                (progn
                (setf l_storeFrontInterface (StoreFrontFactory.jm_getInstance_1 (jm_getStoreName_0 l_weblisketSession)))
                (if (not (null l_storeFrontInterface))
                    (progn
                    (cl-return-from jreturn (TransformInfoHttpStore.jnew_3 l_storeFrontInterface l_propertiesHashMap l_pageContext)))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "No StoreFront with: " (jm_getStoreName_0 l_weblisketSession)))))))
                (progn
                (cl-return-from jreturn (TransformInfoHttpContext.jnew_2 l_propertiesHashMap l_pageContext))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "TransformInfoFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "TransformInfoHttpFactory" "org.allbinary.logic.visual.transform.info")

