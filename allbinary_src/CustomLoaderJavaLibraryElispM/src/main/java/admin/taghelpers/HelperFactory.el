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
;;;; package admin.taghelpers

(defclass HelperFactory (JObject)
  ((f_logUtil :initform nil)))

    
(defun HelperFactory.jnew_0 ()
  (let ((this (make-instance 'HelperFactory)))
    (HelperFactory.jinit_0 this)
    this))

(defun HelperFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun HelperFactory.jm_getInstance_5__1 (l_abeClientInformation l_factoryName l_className l_hashMap l_httpServletRequest)
  (let (l_logUtil l_params l_classes l_abeFactory l_anyType l_error)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_params (JR.newArray nil 2))
            (setf l_classes (JR.newArray nil 2))
            (setf l_abeFactory (AbeFactory.jm_getInstance_0))
            (setf (aref l_classes 0) (JR.className l_hashMap))
            (setf (aref l_classes 1) (jm_getClass_2 l_abeFactory l_abeClientInformation "javax.servlet.http.HttpServletRequest"))
            (setf (aref l_params 0) l_hashMap)
            (setf (aref l_params 1) l_httpServletRequest)
            (setf l_anyType (jm_getInstance_4 l_abeFactory l_abeClientInformation l_className l_classes l_params))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error (JR.concat (JR.concat (JR.concat "Failed To Get Instance Args: HashMap=" (jm_toString_0 l_hashMap)) " HttpServletRequest=") (JR.str l_httpServletRequest)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 l_logUtil l_error (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_error "Failed To Get Instance")
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (jm_put_4 l_logUtil l_error (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun HelperFactory.jm_getInstance_5__2 (l_abeClientInformation l_factoryName l_className l_hashMap l_pageContext)
  (let (l_logUtil l_params l_classes l_abeFactory l_anyType l_error l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_params (JR.newArray nil 2))
            (setf l_classes (JR.newArray nil 2))
            (setf l_abeFactory (AbeFactory.jm_getInstance_0))
            (setf (aref l_classes 0) (JR.className l_hashMap))
            (setf (aref l_classes 1) (jm_getClass_2 l_abeFactory l_abeClientInformation "javax.servlet.jsp.PageContext"))
            (setf (aref l_params 0) l_hashMap)
            (setf (aref l_params 1) l_pageContext)
            (setf l_anyType (jm_getInstance_4 l_abeFactory l_abeClientInformation l_className l_classes l_params))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_error (JR.concat (JR.concat (JR.concat "Failed To Get Instance Args: HashMap=" (jm_toString_0 l_hashMap)) " PageContext=") (JR.str l_pageContext)))
                (jm_put_4 l_logUtil l_error (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

(defun HelperFactory.jm_getInstance_5 (l_abeClientInformation l_factoryName l_className l_hashMap l_pageContext)
  (JR.overload (list
    (list (function HelperFactory.jm_getInstance_5__1) (list "L:AbeClientInformationInterface" "S" "S" "L:HashMap" "L:HttpServletRequest"))
    (list (function HelperFactory.jm_getInstance_5__2) (list "L:AbeClientInformationInterface" "S" "S" "L:HashMap" "L:PageContext"))) l_abeClientInformation l_factoryName l_className l_hashMap l_pageContext))

    
(defun HelperFactory.jm_getInstance_6 (l_abeClientInformation l_factoryName l_className l_hashMap l_specialhashMap l_pageContext)
  (let (l_logUtil l_params l_classes l_abeFactory l_anyType l_error l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_params (JR.newArray nil 3))
            (setf l_classes (JR.newArray nil 3))
            (setf l_abeFactory (AbeFactory.jm_getInstance_0))
            (setf (aref l_classes 0) (JR.className l_hashMap))
            (setf (aref l_classes 1) (JR.className l_specialhashMap))
            (setf (aref l_classes 2) (jm_getClass_2 l_abeFactory l_abeClientInformation "javax.servlet.jsp.PageContext"))
            (setf (aref l_params 0) l_hashMap)
            (setf (aref l_params 1) l_specialhashMap)
            (setf (aref l_params 2) l_pageContext)
            (setf l_anyType (jm_getInstance_4 l_abeFactory l_abeClientInformation l_className l_classes l_params))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_error (JR.concat (JR.concat (JR.concat "Failed To Get Instance Args: HashMap=" (jm_toString_0 l_hashMap)) " PageContext=") (JR.str l_pageContext)))
                (jm_put_4 l_logUtil l_error (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun HelperFactory.jm_getInstance_3 (l_abeClientInformation l_factoryName l_className)
  (let (l_logUtil l_anyType l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_anyType (jm_getInstance_2 (AbeFactory.jm_getInstance_0) l_abeClientInformation l_className))
            (cl-return-from jreturn l_anyType)) (error (cond
 ((JR.catchMatches jcaught (quote (LicensingException ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (JR.throw l_e)))
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_TAGHELPERFACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) (JR.concat l_factoryName "->HelperFactory") "getInstance(String, String, HashMap, PageContext)" l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "HelperFactory" "admin.taghelpers")

