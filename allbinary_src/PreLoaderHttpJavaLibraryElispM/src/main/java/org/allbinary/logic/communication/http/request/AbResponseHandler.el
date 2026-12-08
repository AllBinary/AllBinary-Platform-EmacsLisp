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
;;;; package org.allbinary.logic.communication.http.request

(defclass AbResponseHandler (JObject)
  ((f_logUtil :initform nil)))

    
(defun AbResponseHandler.jnew_0 ()
  (let ((this (make-instance 'AbResponseHandler)))
    (AbResponseHandler.jinit_0 this)
    this))

(defun AbResponseHandler.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun AbResponseHandler.jm_sendJspTagRedirect_2 (l_pageContext l_e)
  (let (l_logUtil)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 l_logUtil "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" l_e)))
            (AbResponseHandler.jm_sendRedirect_2 l_pageContext (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_ERRORPAGE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                (progn
                (jm_put_4 l_logUtil "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" l_e)))
            (JR.throw (JspTagException.jnew_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AbResponseHandler.jm_sendServletRedirect_2 (l_pageContext l_e)
  (let (l_logUtil)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 l_logUtil "Jsp Tag Exception" "AbResponseHandler" "sendJspRedirect()" l_e)))
            (AbResponseHandler.jm_sendRedirect_2 l_pageContext (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_ERRORPAGE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                (progn
                (jm_put_4 l_logUtil "Exception in Redirect Handling" "AbResponseHandler" "sendJspRedirect" l_e)))
            (JR.throw (ServletException.jnew_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AbResponseHandler.jm_sendJspTagLicensingRedirect_2 (l_pageContext l_e)
  (let (l_logUtil)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 l_logUtil "Licensing Exception" "AbResponseHandler" "sendJspTagLicensingRedirect()" l_e)))
            (AbResponseHandler.jm_sendRedirect_2 l_pageContext (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_LICENSEERRORPAGE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                (progn
                (jm_put_4 l_logUtil "Exception in Redirect Handling" "AbResponseHandler" "sendJspTagLicensingRedirect" l_e)))
            (JR.throw (JspTagException.jnew_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AbResponseHandler.jm_sendServletLicensingRedirect_2 (l_pageContext l_e)
  (let (l_logUtil)
    (cl-block jreturn
        (setf l_logUtil (LogUtil.jm_getInstance_0))
        (condition-case jcaught (progn
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_JSPTAGERROR))
                (progn
                (jm_put_4 l_logUtil "Licensing Exception" "AbResponseHandler" "sendServletLicensingRedirect()" l_e)))
            (AbResponseHandler.jm_sendRedirect_2 l_pageContext (slot-value (FREEBLISKET_PATH_GLOBALS.jm_getInstance_0) 'f_LICENSEERRORPAGE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_LICENSINGERROR))
                (progn
                (jm_put_4 l_logUtil "Exception in Redirect Handling" "AbResponseHandler" "sendServletLicensingRedirect" l_e)))
            (JR.throw (ServletException.jnew_0)))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun AbResponseHandler.jm_sendRedirect_2 (l_pageContext l_page)
  (let (l_request l_response l_requestDispatcher)
    (cl-block jreturn
        (setf l_request (jm_getRequest_0 l_pageContext))
        (setf l_response (jm_getResponse_0 l_pageContext))
        (setf l_requestDispatcher (jm_getRequestDispatcher_1 l_request l_page))
        (if (jm_isCommitted_0 l_response)
            (progn
            (jm_sendRedirect_1 l_response l_page))
            (progn
            (condition-case jcaught (progn
                (jm_forward_2 l_requestDispatcher l_request l_response)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                (jm_print_1 (jm_getOut_0 l_pageContext) (JR.concat "Error: " l_page)))) (t (signal (car jcaught) (cdr jcaught)))))))))))


(JR.classPackage "AbResponseHandler" "org.allbinary.logic.communication.http.request")

