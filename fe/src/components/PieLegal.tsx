import { FaEnvelope, FaPhone, FaFacebookF, FaInstagram, FaYoutube, FaTwitter } from "react-icons/fa6";
import logo from "../assets/img/logo.png";

function PieLegal() {
  return (
    <footer className="pie-legal">
      <div className="pie-legal-barra">
        <div className="pie-legal-logo">
          <img src={logo} alt="PromoHunt" />
          <strong>PromoHunt</strong>
        </div>

        <div className="pie-legal-bloque">
          <FaEnvelope />
          <span>Contacto</span>
          <small>promohunt@gmail.com</small>
        </div>

        <div className="pie-legal-bloque">
          <FaPhone />
          <span>Escríbenos</span>
          <small>+57 3196896747 · Colombia</small>
        </div>

        <div className="pie-legal-bloque">
          <span>Síguenos</span>
          <div className="pie-legal-redes">
            <FaFacebookF />
            <FaInstagram />
            <FaYoutube />
            <FaTwitter />
          </div>
        </div>
      </div>

      <div className="pie-legal-derechos">
        <p>© 2026 PromoHunt. Todos los derechos reservados.</p>
        <p>
          Desarrollado por El Equipo Peligro · Los precios y ofertas pertenecen a sus
          respectivas tiendas (Steam, Epic Games) y las marcas y portadas a sus titulares.
        </p>
      </div>
    </footer>
  );
}

export default PieLegal;
