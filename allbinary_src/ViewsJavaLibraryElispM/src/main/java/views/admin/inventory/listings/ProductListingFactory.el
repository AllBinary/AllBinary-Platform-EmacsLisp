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
;;;; package views.admin.inventory.listings

(defclass ProductListingFactory (JObject)
  ())

    
(defun ProductListingFactory.jnew_0 ()
  (let ((this (make-instance 'ProductListingFactory)))
    (ProductListingFactory.jinit_0 this)
    this))

(defun ProductListingFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun ProductListingFactory.jm_getInstance_1 (l_searchRequest)
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (cl-return-from jreturn (ProductListing.jnew_1 l_searchRequest))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) "ProductListingFactory" (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "ProductListingFactory" "views.admin.inventory.listings")

